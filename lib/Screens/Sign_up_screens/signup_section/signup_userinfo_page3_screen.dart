import 'package:gptbanq/utils/user_data_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Config/bloc/app_respotary.dart';
import '../../../Models/base_model.dart';
import '../../../keys/User.dart';
import '../../../translation/dyn_text.dart';
import '../../../utils/custom_style.dart';
import '../../../utils/input_fields/custom_color.dart';
import '../../../utils/input_fields/tax_country_selector_widget.dart';
import '../../../utils/strings.dart';
import '../../../widgets/buttons/default_back_button_widget.dart';
import '../../../widgets/buttons/primary_button_widget.dart';
import '../../../widgets/custom_loading/cutom_progress_bar.dart';
import '../../../widgets/input_fields/input_textform.dart';
import '../../../widgets/select_funds.dart';
import '../../../widgets/toast/custom_toast.dart';
import '../bloc/signup_bloc.dart';

class SignupUserInfoPage3Screen extends StatefulWidget {
  const SignupUserInfoPage3Screen({super.key});

  @override
  State<SignupUserInfoPage3Screen> createState() =>
      _SignupUserInfoPage3ScreenState();
}

class _SignupUserInfoPage3ScreenState extends State<SignupUserInfoPage3Screen> {
  final _signupUserInfoPage3Key = GlobalKey<FormState>();

  final TextEditingController _taxCountry = TextEditingController();
  final TextEditingController _taxNumberController = TextEditingController();
  final TextEditingController _sourceOfFundsController =
      TextEditingController();
  final TextEditingController _purposeOfAccountController =
      TextEditingController();

  bool active = false;

  final SignupBloc _signupBloc = SignupBloc();
  final AppRespo appRespo = AppRespo();

  @override
  void initState() {
    _signupUserInfoPage3Key.currentState?.validate();
    super.initState();

    _signupBloc.add(incomesourceEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.scaffoldBg,
      resizeToAvoidBottomInset: true,
      body: BlocListener(
        bloc: _signupBloc,
        listener: (context, SignupState state) {
          if (state.statusModel?.status == 0) {
            CustomToast.showError(
                context, "Sorry!", state.statusModel!.message!);
          }

          if (state.signUpResponseModel?.status == 1) {
            UserDataManager().statusMessageSave(
                state.signUpResponseModel!.message.toString());
            Navigator.pushNamedAndRemoveUntil(
                context, 'kycWelcomeScreen', (route) => false);
          } else if (state.signUpResponseModel?.status == 0) {
            CustomToast.showError(
                context, "Sorry!", state.signUpResponseModel!.message!);
          }
        },
        child: BlocBuilder(
          bloc: _signupBloc,
          builder: (context, SignupState state) {
            return SafeArea(
              child: Container(
                width: double.maxFinite,
                height: double.maxFinite,
                padding: const EdgeInsets.only(left: 16, right: 16, top: 40),
                child: ProgressHUD(
                  inAsyncCall: state.isloading,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          DefaultBackButtonWidget(
                              onTap: () => Navigator.pop(context)),
                          DynText("Step 3/3",
                              style: CustomStyle.loginSubTitleStyle),
                        ],
                      ),
                      const SizedBox(height: 15),
                      DynText(Strings.signUpTitleStep3,
                          style: CustomStyle.loginTitleStyle),
                      DynText(Strings.signUpSubTitleStep3,
                          style: CustomStyle.loginSubTitleStyle),

                      // Expanded must be here
                      Expanded(
                        child: Form(
                          key: _signupUserInfoPage3Key,
                          child: ListView(
                            shrinkWrap: true,
                            children: [
                              TextCountrySelectorWidget(
                                controller: _taxCountry,
                                hint: 'Select Country',
                                label: 'Country',
                                nationality: false,
                                listitems: BaseModel.availableCountriesList,
                                selectString: 'Select Country',
                                onCountrySelected: (value) {},
                                appRepo: appRespo,
                              ),
                              InputTextCustom(
                                controller: _taxNumberController,
                                hint: 'Tax Number',
                                label:
                                    'Tax number (If you don\'t have write "N/A")',
                                isEmail: false,
                                isPassword: false,
                                onChanged: () {
                                  if (_signupUserInfoPage3Key.currentState!
                                      .validate()) {
                                    setState(() => active = true);
                                  }
                                },
                              ),
                              InputSelectFunds(
                                controller: _sourceOfFundsController,
                                hint: 'Source of funds',
                                label: 'Source of funds',
                                listItems:
                                    state.incomeModel?.incomeSource ?? const [],
                                selectString: 'Source of funds',
                              ),
                              InputTextCustom(
                                controller: _purposeOfAccountController,
                                hint: 'Why you opening this account ?',
                                label: 'purpose of account',
                                isEmail: false,
                                isPassword: false,
                                onChanged: () {
                                  if (_signupUserInfoPage3Key.currentState!
                                      .validate()) {
                                    setState(() => active = true);
                                  }
                                },
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 20),
                                child: PrimaryButtonWidget(
                                  onPressed: () {
                                    if (_signupUserInfoPage3Key.currentState!
                                        .validate()) {
                                      User.taxincome =
                                          _taxNumberController.text;
                                      User.icomesource =
                                          _sourceOfFundsController.text;
                                      User.purpose =
                                          _purposeOfAccountController.text;
                                      _signupBloc
                                          .add(SignupPersonalDataEvent());

                                      printUserDebug();
                                    }
                                  },
                                  buttonText: 'Continue',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void printUserDebug() {
    debugPrint("---- USER DEBUG ----");
    debugPrint("phonecode: ${check(User.Phonecode, 'phonecode')}");
    debugPrint("phonenumber: ${check(User.Phonenumber, 'phonenumber')}");
    debugPrint("nationality: ${check(User.Nationality, 'nationality')}");
    debugPrint("dob: ${check(User.dob, 'dob')}");
    debugPrint("gender: ${check(User.Gender, 'gender')}");
    debugPrint("address: ${check(User.address, 'address')}");
    debugPrint("city: ${check(User.city, 'city')}");
    debugPrint("country: ${check(User.Country, 'country')}");
    debugPrint("zipcode: ${check(User.postcode, 'zipcode')}");
    debugPrint("device_token: ${check(User.deviceToken, 'device_token')}");
    debugPrint("country_pay_tax: ${check(User.TaxCountry, 'country_pay_tax')}");
    debugPrint(
        "tax_personal_number: ${check(User.taxincome, 'tax_personal_number')}");
    debugPrint("income_source: ${check(User.icomesource, 'income_source')}");
    debugPrint("purpose_account: ${check(User.purpose, 'purpose_account')}");
    debugPrint("--------------------");
  }
}

String check(String? value, String name) {
  if (value == null || value.trim().isEmpty) {
    return "missing $name";
  }
  return value;
}
