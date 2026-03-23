import 'dart:developer';
import 'package:flutter_riverpod/flutter_riverpod.dart';

base class Observers extends ProviderObserver {
  @override
  void didUpdateProvider(
      ProviderObserverContext context,
      Object? previousValue,
      Object? newValue,
      ) {
    final providerName = context.provider.name ?? context.provider.runtimeType;

    log('''
{
  "provider": "$providerName",
  "newValue": "$newValue"
}''');
  }

  @override
  void didDisposeProvider(ProviderObserverContext context) {
    final providerName = context.provider.name ?? context.provider.runtimeType;

    log('''
{
  "provider": "$providerName",
  "newValue": "disposed"
}''');
  }
}
