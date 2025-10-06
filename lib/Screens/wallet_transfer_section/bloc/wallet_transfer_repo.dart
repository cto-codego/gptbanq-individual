import 'dart:convert';

import 'package:gptbanq/Models/binficary_model.dart';
import 'package:gptbanq/Models/status_model.dart';
import 'package:gptbanq/Models/wallet_transfer/wallet_transfer_iban_list_model.dart';
import 'package:gptbanq/networking/network_manager.dart';
import 'package:gptbanq/utils/api_exception.dart';
import 'package:gptbanq/utils/user_data_manager.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import '../../../networking/app_config.dart';


class WalletTransferRepo {
  Future walletTransferIbanList({required String ibanId}) async {
    try {
      String userId = await UserDataManager().getUserId();
      String token = await UserDataManager().getToken();

      Map<String, dynamic> bodyData = {
        "authkey": AppConfig.authKey,
        "secretkey": AppConfig.secretKey,
        "whitelablel": AppConfig.whiteLabel,
        "user_id": userId,
        "token": token,
        "iban_id": ibanId,
      };

      debugPrint(" 📒📒📒 bodyData 📒📒📒");
      debugPrint(bodyData.toString());
      Response? response = await NetworkManager().callApi(
          method: HttpMethod.Post,
          body: bodyData,
          urlEndPoint: AppConfig.walletTransferIbanList);

      debugPrint("Wallet Transfer Iban List : $response");
      Map<String, dynamic> jsonResponse = jsonDecode(response!.data);
      return WalletTransferIbanListModel.fromJson(jsonResponse);
    } on ApiException catch (e) {
      debugPrint(e.toString());
      // ignore: use_rethrow_when_possible
      throw (e);
    } catch (e) {
      debugPrint(e.toString());
      // ignore: use_rethrow_when_possible
      throw (e);
    }
  } Future walletTransferMove({required String senderIbanId, required String receiverIbanId, required String amount}) async {
    try {
      String userId = await UserDataManager().getUserId();
      String token = await UserDataManager().getToken();

      Map<String, dynamic> bodyData = {
        "authkey": AppConfig.authKey,
        "secretkey": AppConfig.secretKey,
        "whitelablel": AppConfig.whiteLabel,
        "user_id": userId,
        "token": token,
        "sender_iban_id": senderIbanId,
        "receiver_iban_id": receiverIbanId,
        "amount": amount,
      };

      debugPrint(" 📒📒📒 bodyData 📒📒📒");
      debugPrint(bodyData.toString());
      Response? response = await NetworkManager().callApi(
          method: HttpMethod.Post,
          body: bodyData,
          urlEndPoint: AppConfig.walletTransferMove);

      debugPrint("Wallet Transfer Iban List : $response");
      Map<String, dynamic> jsonResponse = jsonDecode(response!.data);
      return StatusModel.fromJson(jsonResponse);
    } on ApiException catch (e) {
      debugPrint(e.toString());
      // ignore: use_rethrow_when_possible
      throw (e);
    } catch (e) {
      debugPrint(e.toString());
      // ignore: use_rethrow_when_possible
      throw (e);
    }
  }



}
