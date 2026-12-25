// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `My Goals`
  String get goals {
    return Intl.message('My Goals', name: 'goals', desc: '', args: []);
  }

  /// `Your goals will be here`
  String get hr {
    return Intl.message(
      'Your goals will be here',
      name: 'hr',
      desc: '',
      args: [],
    );
  }

  /// `Goals`
  String get pn1 {
    return Intl.message('Goals', name: 'pn1', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `App settings`
  String get sttapp {
    return Intl.message('App settings', name: 'sttapp', desc: '', args: []);
  }

  /// `Help`
  String get hlp {
    return Intl.message('Help', name: 'hlp', desc: '', args: []);
  }

  /// `Profile photo`
  String get ptpr {
    return Intl.message('Profile photo', name: 'ptpr', desc: '', args: []);
  }

  /// `What's your name?`
  String get yrnm {
    return Intl.message('What\'s your name?', name: 'yrnm', desc: '', args: []);
  }

  /// `Your username`
  String get eml {
    return Intl.message('Your username', name: 'eml', desc: '', args: []);
  }

  /// `Delete account`
  String get dlt {
    return Intl.message('Delete account', name: 'dlt', desc: '', args: []);
  }

  /// `Enter name`
  String get vdtyrnm {
    return Intl.message('Enter name', name: 'vdtyrnm', desc: '', args: []);
  }

  /// `Enter your username`
  String get vdteml {
    return Intl.message(
      'Enter your username',
      name: 'vdteml',
      desc: '',
      args: [],
    );
  }

  /// `No name`
  String get nnm {
    return Intl.message('No name', name: 'nnm', desc: '', args: []);
  }

  /// `No username`
  String get nml {
    return Intl.message('No username', name: 'nml', desc: '', args: []);
  }

  /// `Edit`
  String get rdkt {
    return Intl.message('Edit', name: 'rdkt', desc: '', args: []);
  }

  /// `Ask a question\nand we will answer\nas soon as possible`
  String get zadvop {
    return Intl.message(
      'Ask a question\nand we will answer\nas soon as possible',
      name: 'zadvop',
      desc: '',
      args: [],
    );
  }

  /// `Choose the option\nby which\nyou will contact us`
  String get msngr {
    return Intl.message(
      'Choose the option\nby which\nyou will contact us',
      name: 'msngr',
      desc: '',
      args: [],
    );
  }

  /// `In case of problems with the internet and requests,\nor with a very large number of requests,\nthe answer to your question\nmay take from 5 to 30 days or more.`
  String get intrnt {
    return Intl.message(
      'In case of problems with the internet and requests,\nor with a very large number of requests,\nthe answer to your question\nmay take from 5 to 30 days or more.',
      name: 'intrnt',
      desc: '',
      args: [],
    );
  }

  /// `Customize the app`
  String get nstrt {
    return Intl.message('Customize the app', name: 'nstrt', desc: '', args: []);
  }

  /// `for yourself`
  String get pdcb {
    return Intl.message('for yourself', name: 'pdcb', desc: '', args: []);
  }

  /// `Design`
  String get ofrv {
    return Intl.message('Design', name: 'ofrv', desc: '', args: []);
  }

  /// `Notifications`
  String get uvedv {
    return Intl.message('Notifications', name: 'uvedv', desc: '', args: []);
  }

  /// `Security`
  String get bezv {
    return Intl.message('Security', name: 'bezv', desc: '', args: []);
  }

  /// `About the app`
  String get prilv {
    return Intl.message('About the app', name: 'prilv', desc: '', args: []);
  }

  /// `Email`
  String get pcht {
    return Intl.message('Email', name: 'pcht', desc: '', args: []);
  }

  /// `waveofgoals@hotmail.com`
  String get supportEmail {
    return Intl.message(
      'waveofgoals@hotmail.com',
      name: 'supportEmail',
      desc: '',
      args: [],
    );
  }

  /// `Hello,`
  String get emailBody {
    return Intl.message('Hello,', name: 'emailBody', desc: '', args: []);
  }

  /// `Telegram channel wave`
  String get tgw {
    return Intl.message(
      'Telegram channel wave',
      name: 'tgw',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get pltknf {
    return Intl.message('Privacy Policy', name: 'pltknf', desc: '', args: []);
  }

  /// `Terms of Service`
  String get usl {
    return Intl.message('Terms of Service', name: 'usl', desc: '', args: []);
  }

  /// `Version {version}`
  String ver(Object version) {
    return Intl.message(
      'Version $version',
      name: 'ver',
      desc: '',
      args: [version],
    );
  }

  /// `Language`
  String get lngv {
    return Intl.message('Language', name: 'lngv', desc: '', args: []);
  }

  /// `App theme`
  String get tmv {
    return Intl.message('App theme', name: 'tmv', desc: '', args: []);
  }

  /// `Text size`
  String get rzmrv {
    return Intl.message('Text size', name: 'rzmrv', desc: '', args: []);
  }

  /// `App icon`
  String get ikn {
    return Intl.message('App icon', name: 'ikn', desc: '', args: []);
  }

  /// `Russian`
  String get rus {
    return Intl.message('Russian', name: 'rus', desc: '', args: []);
  }

  /// `English`
  String get en {
    return Intl.message('English', name: 'en', desc: '', args: []);
  }

  /// `System`
  String get s {
    return Intl.message('System', name: 's', desc: '', args: []);
  }

  /// `White`
  String get w {
    return Intl.message('White', name: 'w', desc: '', args: []);
  }

  /// `Dark`
  String get d {
    return Intl.message('Dark', name: 'd', desc: '', args: []);
  }

  /// `Bold Text`
  String get jir {
    return Intl.message('Bold Text', name: 'jir', desc: '', args: []);
  }

  /// `Password`
  String get prl {
    return Intl.message('Password', name: 'prl', desc: '', args: []);
  }

  /// `Passcode Lock`
  String get kod {
    return Intl.message('Passcode Lock', name: 'kod', desc: '', args: []);
  }

  /// `Passkeys`
  String get key {
    return Intl.message('Passkeys', name: 'key', desc: '', args: []);
  }

  /// `What is this? This is our proprietary ws1.1 encryption system, protecting your personal data from prying eyes.`
  String get ws {
    return Intl.message(
      'What is this? This is our proprietary ws1.1 encryption system, protecting your personal data from prying eyes.',
      name: 'ws',
      desc: '',
      args: [],
    );
  }

  /// `For more information click here`
  String get pdrbn {
    return Intl.message(
      'For more information click here',
      name: 'pdrbn',
      desc: '',
      args: [],
    );
  }

  /// `Sound`
  String get zv {
    return Intl.message('Sound', name: 'zv', desc: '', args: []);
  }

  /// `Vibration`
  String get vib {
    return Intl.message('Vibration', name: 'vib', desc: '', args: []);
  }

  /// `Show text`
  String get tx {
    return Intl.message('Show text', name: 'tx', desc: '', args: []);
  }

  /// `Select a goal type`
  String get tpcl {
    return Intl.message('Select a goal type', name: 'tpcl', desc: '', args: []);
  }

  /// `click the desired option`
  String get ng {
    return Intl.message(
      'click the desired option',
      name: 'ng',
      desc: '',
      args: [],
    );
  }

  /// `Regular goal`
  String get ob {
    return Intl.message('Regular goal', name: 'ob', desc: '', args: []);
  }

  /// `Money goal`
  String get den {
    return Intl.message('Money goal', name: 'den', desc: '', args: []);
  }

  /// `Continue`
  String get pro {
    return Intl.message('Continue', name: 'pro', desc: '', args: []);
  }

  /// `How much do you want to save?`
  String get clol {
    return Intl.message(
      'How much do you want to save?',
      name: 'clol',
      desc: '',
      args: [],
    );
  }

  /// `How much have you already accumulated?`
  String get ckolnak {
    return Intl.message(
      'How much have you already accumulated?',
      name: 'ckolnak',
      desc: '',
      args: [],
    );
  }

  /// `enter the amount`
  String get vps {
    return Intl.message('enter the amount', name: 'vps', desc: '', args: []);
  }

  /// `Enter the amount`
  String get vvedsum {
    return Intl.message(
      'Enter the amount',
      name: 'vvedsum',
      desc: '',
      args: [],
    );
  }

  /// `Enter the amount and click '$'\nto select the currency`
  String get vpsum {
    return Intl.message(
      'Enter the amount and click \'\$\'\nto select the currency',
      name: 'vpsum',
      desc: '',
      args: [],
    );
  }

  /// `Select the date`
  String get vbdt {
    return Intl.message('Select the date', name: 'vbdt', desc: '', args: []);
  }

  /// `until which you want to save`
  String get dkhk {
    return Intl.message(
      'until which you want to save',
      name: 'dkhk',
      desc: '',
      args: [],
    );
  }

  /// `Goal created!`
  String get md {
    return Intl.message('Goal created!', name: 'md', desc: '', args: []);
  }

  /// `Do you want to create another one?`
  String get wnt {
    return Intl.message(
      'Do you want to create another one?',
      name: 'wnt',
      desc: '',
      args: [],
    );
  }

  /// `Yes`
  String get yes {
    return Intl.message('Yes', name: 'yes', desc: '', args: []);
  }

  /// `No`
  String get no {
    return Intl.message('No', name: 'no', desc: '', args: []);
  }

  /// `Enter your goal name`
  String get naz {
    return Intl.message(
      'Enter your goal name',
      name: 'naz',
      desc: '',
      args: [],
    );
  }

  /// `enter in the field below`
  String get vvpv {
    return Intl.message(
      'enter in the field below',
      name: 'vvpv',
      desc: '',
      args: [],
    );
  }

  /// `Select an emoji`
  String get em {
    return Intl.message('Select an emoji', name: 'em', desc: '', args: []);
  }

  /// `which will appear next to the name`
  String get kbrsn {
    return Intl.message(
      'which will appear next to the name',
      name: 'kbrsn',
      desc: '',
      args: [],
    );
  }

  /// `Enter name`
  String get vdnz {
    return Intl.message('Enter name', name: 'vdnz', desc: '', args: []);
  }

  /// `Your emoji goes here`
  String get zbve {
    return Intl.message(
      'Your emoji goes here',
      name: 'zbve',
      desc: '',
      args: [],
    );
  }

  /// `Click to select`
  String get nhv {
    return Intl.message('Click to select', name: 'nhv', desc: '', args: []);
  }

  /// ` Until `
  String get dd {
    return Intl.message(' Until ', name: 'dd', desc: '', args: []);
  }

  /// `Tasks`
  String get zad {
    return Intl.message('Tasks', name: 'zad', desc: '', args: []);
  }

  /// `Add task`
  String get dob {
    return Intl.message('Add task', name: 'dob', desc: '', args: []);
  }

  /// `No tasks`
  String get nz {
    return Intl.message('No tasks', name: 'nz', desc: '', args: []);
  }

  /// `Add the first task\nfor your goal`
  String get dobpz {
    return Intl.message(
      'Add the first task\nfor your goal',
      name: 'dobpz',
      desc: '',
      args: [],
    );
  }

  /// `Delete task?`
  String get udlz {
    return Intl.message('Delete task?', name: 'udlz', desc: '', args: []);
  }

  /// `Cancel`
  String get ot {
    return Intl.message('Cancel', name: 'ot', desc: '', args: []);
  }

  /// `Delete`
  String get udalit {
    return Intl.message('Delete', name: 'udalit', desc: '', args: []);
  }

  /// `New task`
  String get nvzad {
    return Intl.message('New task', name: 'nvzad', desc: '', args: []);
  }

  /// `Task Name`
  String get nzzad {
    return Intl.message('Task Name', name: 'nzzad', desc: '', args: []);
  }

  /// `Select a time`
  String get vvnap {
    return Intl.message('Select a time', name: 'vvnap', desc: '', args: []);
  }

  /// `Add`
  String get db {
    return Intl.message('Add', name: 'db', desc: '', args: []);
  }

  /// `An error occurred. Please try again later`
  String get err {
    return Intl.message(
      'An error occurred. Please try again later',
      name: 'err',
      desc: '',
      args: [],
    );
  }

  /// `Task added`
  String get add {
    return Intl.message('Task added', name: 'add', desc: '', args: []);
  }

  /// `Task deleted`
  String get delete {
    return Intl.message('Task deleted', name: 'delete', desc: '', args: []);
  }

  /// `Today at`
  String get tdy {
    return Intl.message('Today at', name: 'tdy', desc: '', args: []);
  }

  /// `Tomorrow at`
  String get tmrw {
    return Intl.message('Tomorrow at', name: 'tmrw', desc: '', args: []);
  }

  /// `No reminder`
  String get bznp {
    return Intl.message('No reminder', name: 'bznp', desc: '', args: []);
  }

  /// `Accumulate`
  String get nak {
    return Intl.message('Accumulate', name: 'nak', desc: '', args: []);
  }

  /// `Add`
  String get pop {
    return Intl.message('Add', name: 'pop', desc: '', args: []);
  }

  /// `Withdraw`
  String get otnt {
    return Intl.message('Withdraw', name: 'otnt', desc: '', args: []);
  }

  /// `Replenishment history`
  String get istr {
    return Intl.message(
      'Replenishment history',
      name: 'istr',
      desc: '',
      args: [],
    );
  }

  /// `No top-ups`
  String get netpop {
    return Intl.message('No top-ups', name: 'netpop', desc: '', args: []);
  }

  /// `Today`
  String get seg {
    return Intl.message('Today', name: 'seg', desc: '', args: []);
  }

  /// `Yesterday`
  String get vhr {
    return Intl.message('Yesterday', name: 'vhr', desc: '', args: []);
  }

  /// `Jan`
  String get jan {
    return Intl.message('Jan', name: 'jan', desc: '', args: []);
  }

  /// `Feb`
  String get feb {
    return Intl.message('Feb', name: 'feb', desc: '', args: []);
  }

  /// `Mar`
  String get mar {
    return Intl.message('Mar', name: 'mar', desc: '', args: []);
  }

  /// `Apr`
  String get apr {
    return Intl.message('Apr', name: 'apr', desc: '', args: []);
  }

  /// `May`
  String get may {
    return Intl.message('May', name: 'may', desc: '', args: []);
  }

  /// `Jun`
  String get jun {
    return Intl.message('Jun', name: 'jun', desc: '', args: []);
  }

  /// `Jul`
  String get jul {
    return Intl.message('Jul', name: 'jul', desc: '', args: []);
  }

  /// `Aug`
  String get aug {
    return Intl.message('Aug', name: 'aug', desc: '', args: []);
  }

  /// `Sep`
  String get sep {
    return Intl.message('Sep', name: 'sep', desc: '', args: []);
  }

  /// `Oct`
  String get oct {
    return Intl.message('Oct', name: 'oct', desc: '', args: []);
  }

  /// `Nov`
  String get nov {
    return Intl.message('Nov', name: 'nov', desc: '', args: []);
  }

  /// `Dec`
  String get dec {
    return Intl.message('Dec', name: 'dec', desc: '', args: []);
  }

  /// `Allow notifications in system settings`
  String get razuved {
    return Intl.message(
      'Allow notifications in system settings',
      name: 'razuved',
      desc: '',
      args: [],
    );
  }

  /// `Reminders`
  String get nap {
    return Intl.message('Reminders', name: 'nap', desc: '', args: []);
  }

  /// `Task Notifications`
  String get uvedozad {
    return Intl.message(
      'Task Notifications',
      name: 'uvedozad',
      desc: '',
      args: [],
    );
  }

  /// `Reminder`
  String get srttkst {
    return Intl.message('Reminder', name: 'srttkst', desc: '', args: []);
  }

  /// `Task reminder`
  String get napozad {
    return Intl.message('Task reminder', name: 'napozad', desc: '', args: []);
  }

  /// `Skip`
  String get skip {
    return Intl.message('Skip', name: 'skip', desc: '', args: []);
  }

  /// `Enter a value`
  String get vvedznach {
    return Intl.message('Enter a value', name: 'vvedznach', desc: '', args: []);
  }

  /// `Saved more than needed`
  String get nakbols {
    return Intl.message(
      'Saved more than needed',
      name: 'nakbols',
      desc: '',
      args: [],
    );
  }

  /// `Unpin`
  String get otkrp {
    return Intl.message('Unpin', name: 'otkrp', desc: '', args: []);
  }

  /// `Pin`
  String get zakrp {
    return Intl.message('Pin', name: 'zakrp', desc: '', args: []);
  }

  /// `Edit`
  String get izmen {
    return Intl.message('Edit', name: 'izmen', desc: '', args: []);
  }

  /// `Share`
  String get pod {
    return Intl.message('Share', name: 'pod', desc: '', args: []);
  }

  /// `🎯 Goal:`
  String get sg {
    return Intl.message('🎯 Goal:', name: 'sg', desc: '', args: []);
  }

  /// `📈 Progress:`
  String get sp {
    return Intl.message('📈 Progress:', name: 'sp', desc: '', args: []);
  }

  /// `📅 Deadline:`
  String get sd {
    return Intl.message('📅 Deadline:', name: 'sd', desc: '', args: []);
  }

  /// `💰 Goal to accumulate`
  String get smg {
    return Intl.message(
      '💰 Goal to accumulate',
      name: 'smg',
      desc: '',
      args: [],
    );
  }

  /// `💵 Already accumulated`
  String get sumg {
    return Intl.message(
      '💵 Already accumulated',
      name: 'sumg',
      desc: '',
      args: [],
    );
  }

  /// `Verify identity`
  String get pdtlic {
    return Intl.message('Verify identity', name: 'pdtlic', desc: '', args: []);
  }

  /// `Turn On Passcode`
  String get turnOnPasscode {
    return Intl.message(
      'Turn On Passcode',
      name: 'turnOnPasscode',
      desc: '',
      args: [],
    );
  }

  /// `Turn Off Passcode`
  String get turnOffPasscode {
    return Intl.message(
      'Turn Off Passcode',
      name: 'turnOffPasscode',
      desc: '',
      args: [],
    );
  }

  /// `Change Passcode`
  String get changePasscode {
    return Intl.message(
      'Change Passcode',
      name: 'changePasscode',
      desc: '',
      args: [],
    );
  }

  /// `Auto-Lock`
  String get autoLock {
    return Intl.message('Auto-Lock', name: 'autoLock', desc: '', args: []);
  }

  /// `Immediately`
  String get autoLockInstant {
    return Intl.message(
      'Immediately',
      name: 'autoLockInstant',
      desc: '',
      args: [],
    );
  }

  /// `After 1 minute`
  String get autoLockOneMinute {
    return Intl.message(
      'After 1 minute',
      name: 'autoLockOneMinute',
      desc: '',
      args: [],
    );
  }

  /// `After 5 minutes`
  String get autoLockFiveMinutes {
    return Intl.message(
      'After 5 minutes',
      name: 'autoLockFiveMinutes',
      desc: '',
      args: [],
    );
  }

  /// `After 1 hour`
  String get autoLockOneHour {
    return Intl.message(
      'After 1 hour',
      name: 'autoLockOneHour',
      desc: '',
      args: [],
    );
  }

  /// `After 5 hours`
  String get autoLockFiveHours {
    return Intl.message(
      'After 5 hours',
      name: 'autoLockFiveHours',
      desc: '',
      args: [],
    );
  }

  /// `Touch ID / Face ID`
  String get useBiometrics {
    return Intl.message(
      'Touch ID / Face ID',
      name: 'useBiometrics',
      desc: '',
      args: [],
    );
  }

  /// `Turn Off Passcode?`
  String get turnOffPasscodeTitle {
    return Intl.message(
      'Turn Off Passcode?',
      name: 'turnOffPasscodeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to turn off the passcode? This will reduce the app's security.`
  String get turnOffPasscodeMessage {
    return Intl.message(
      'Are you sure you want to turn off the passcode? This will reduce the app\'s security.',
      name: 'turnOffPasscodeMessage',
      desc: '',
      args: [],
    );
  }

  /// `Enable Biometrics?`
  String get enableBiometricsTitle {
    return Intl.message(
      'Enable Biometrics?',
      name: 'enableBiometricsTitle',
      desc: '',
      args: [],
    );
  }

  /// `You can use Touch ID or Face ID instead of entering your passcode.`
  String get enableBiometricsMessage {
    return Intl.message(
      'You can use Touch ID or Face ID instead of entering your passcode.',
      name: 'enableBiometricsMessage',
      desc: '',
      args: [],
    );
  }

  /// `Turn Off`
  String get turnOff {
    return Intl.message('Turn Off', name: 'turnOff', desc: '', args: []);
  }

  /// `Not Now`
  String get notNow {
    return Intl.message('Not Now', name: 'notNow', desc: '', args: []);
  }

  /// `Enable`
  String get enable {
    return Intl.message('Enable', name: 'enable', desc: '', args: []);
  }

  /// `Wrong PIN`
  String get wrongPin {
    return Intl.message('Wrong PIN', name: 'wrongPin', desc: '', args: []);
  }

  /// `PINs don't match, try again`
  String get pinMismatch {
    return Intl.message(
      'PINs don\'t match, try again',
      name: 'pinMismatch',
      desc: '',
      args: [],
    );
  }

  /// `Set PIN`
  String get setPin {
    return Intl.message('Set PIN', name: 'setPin', desc: '', args: []);
  }

  /// `Repeat PIN`
  String get repeatPin {
    return Intl.message('Repeat PIN', name: 'repeatPin', desc: '', args: []);
  }

  /// `Enter PIN`
  String get enterPin {
    return Intl.message('Enter PIN', name: 'enterPin', desc: '', args: []);
  }

  /// `*A username is a unique, easy-to-remember name used instead of an email address.`
  String get usrname {
    return Intl.message(
      '*A username is a unique, easy-to-remember name used instead of an email address.',
      name: 'usrname',
      desc: '',
      args: [],
    );
  }

  /// `Registration successful!`
  String get uspeshnreg {
    return Intl.message(
      'Registration successful!',
      name: 'uspeshnreg',
      desc: '',
      args: [],
    );
  }

  /// `Registration`
  String get reg {
    return Intl.message('Registration', name: 'reg', desc: '', args: []);
  }

  /// `Log in to your account`
  String get voivsv {
    return Intl.message(
      'Log in to your account',
      name: 'voivsv',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Username`
  String get usrnm {
    return Intl.message('Username', name: 'usrnm', desc: '', args: []);
  }

  /// `The @ symbol is not required`
  String get ntreb {
    return Intl.message(
      'The @ symbol is not required',
      name: 'ntreb',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 6 characters long`
  String get prlot {
    return Intl.message(
      'Password must be at least 6 characters long',
      name: 'prlot',
      desc: '',
      args: [],
    );
  }

  /// `Create account`
  String get creat {
    return Intl.message('Create account', name: 'creat', desc: '', args: []);
  }

  /// `Log in`
  String get vti {
    return Intl.message('Log in', name: 'vti', desc: '', args: []);
  }

  /// `Already have an account?\nClick to log in`
  String get uject {
    return Intl.message(
      'Already have an account?\nClick to log in',
      name: 'uject',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account?\nClick to create one`
  String get netsoz {
    return Intl.message(
      'Don\'t have an account?\nClick to create one',
      name: 'netsoz',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get viti {
    return Intl.message('Log out', name: 'viti', desc: '', args: []);
  }

  /// `If you confirm this action, all your data will be deleted.`
  String get potverudal {
    return Intl.message(
      'If you confirm this action, all your data will be deleted.',
      name: 'potverudal',
      desc: '',
      args: [],
    );
  }

  /// `If you confirm this action, you will log out of this account. The account will not be deleted, and no data will be lost.`
  String get potverviti {
    return Intl.message(
      'If you confirm this action, you will log out of this account. The account will not be deleted, and no data will be lost.',
      name: 'potverviti',
      desc: '',
      args: [],
    );
  }

  /// `This username is already taken, please choose another one!`
  String get zan {
    return Intl.message(
      'This username is already taken, please choose another one!',
      name: 'zan',
      desc: '',
      args: [],
    );
  }

  /// `Data protected`
  String get danzah {
    return Intl.message('Data protected', name: 'danzah', desc: '', args: []);
  }

  /// `All your data is protected by ws1.1 end-to-end encryption.\n\nEncryption takes place locally on your device before transmission to the cloud. The wave server sees only a random string of characters.`
  String get opiszah {
    return Intl.message(
      'All your data is protected by ws1.1 end-to-end encryption.\n\nEncryption takes place locally on your device before transmission to the cloud. The wave server sees only a random string of characters.',
      name: 'opiszah',
      desc: '',
      args: [],
    );
  }

  /// `Current password`
  String get tekprl {
    return Intl.message('Current password', name: 'tekprl', desc: '', args: []);
  }

  /// `New password`
  String get novprl {
    return Intl.message('New password', name: 'novprl', desc: '', args: []);
  }

  /// `The new password must not match the old one`
  String get ndlsvsstr {
    return Intl.message(
      'The new password must not match the old one',
      name: 'ndlsvsstr',
      desc: '',
      args: [],
    );
  }

  /// `Change`
  String get smen {
    return Intl.message('Change', name: 'smen', desc: '', args: []);
  }

  /// `User not found`
  String get polnn {
    return Intl.message('User not found', name: 'polnn', desc: '', args: []);
  }

  /// `Incorrect password`
  String get nevprl {
    return Intl.message(
      'Incorrect password',
      name: 'nevprl',
      desc: '',
      args: [],
    );
  }

  /// `Write down your username and password; \nif you lose this information, you will \nnot be able to access your account.`
  String get pred1 {
    return Intl.message(
      'Write down your username and password; \nif you lose this information, you will \nnot be able to access your account.',
      name: 'pred1',
      desc: '',
      args: [],
    );
  }

  /// `Have you written down your \nusername and password?`
  String get pred2 {
    return Intl.message(
      'Have you written down your \nusername and password?',
      name: 'pred2',
      desc: '',
      args: [],
    );
  }

  /// `If you lose your username, password, or both, you will not be able to log back into your account or recover your data; therefore, we recommend writing down your password and username to avoid losing access. By clicking the button, you confirm that you accept responsibility for safeguarding your data and ensuring you can access it at any time.`
  String get pred3 {
    return Intl.message(
      'If you lose your username, password, or both, you will not be able to log back into your account or recover your data; therefore, we recommend writing down your password and username to avoid losing access. By clicking the button, you confirm that you accept responsibility for safeguarding your data and ensuring you can access it at any time.',
      name: 'pred3',
      desc: '',
      args: [],
    );
  }

  /// `Yes, I have written it down`
  String get yesido {
    return Intl.message(
      'Yes, I have written it down',
      name: 'yesido',
      desc: '',
      args: [],
    );
  }

  /// `Attention!`
  String get permIntroTitle {
    return Intl.message(
      'Attention!',
      name: 'permIntroTitle',
      desc: '',
      args: [],
    );
  }

  /// `The system is about to ask you for three permissions. They're needed so that task reminders arrive on time and work correctly.`
  String get permIntroDesc {
    return Intl.message(
      'The system is about to ask you for three permissions. They\'re needed so that task reminders arrive on time and work correctly.',
      name: 'permIntroDesc',
      desc: '',
      args: [],
    );
  }

  /// `Notification permission — so you can receive reminders.`
  String get permIntroNotif {
    return Intl.message(
      'Notification permission — so you can receive reminders.',
      name: 'permIntroNotif',
      desc: '',
      args: [],
    );
  }

  /// `Exact reminders permission — so notifications arrive exactly when you set them.`
  String get permIntroAlarm {
    return Intl.message(
      'Exact reminders permission — so notifications arrive exactly when you set them.',
      name: 'permIntroAlarm',
      desc: '',
      args: [],
    );
  }

  /// `Background activity permission — on some devices, reminders may not work without this.`
  String get permIntroBattery {
    return Intl.message(
      'Background activity permission — on some devices, reminders may not work without this.',
      name: 'permIntroBattery',
      desc: '',
      args: [],
    );
  }

  /// `We don't use these permissions for anything bad — they're only needed for reminders to work properly.`
  String get permIntroFooter {
    return Intl.message(
      'We don\'t use these permissions for anything bad — they\'re only needed for reminders to work properly.',
      name: 'permIntroFooter',
      desc: '',
      args: [],
    );
  }

  /// `Got it`
  String get permIntroOk {
    return Intl.message('Got it', name: 'permIntroOk', desc: '', args: []);
  }

  /// `Planner`
  String get planner {
    return Intl.message('Planner', name: 'planner', desc: '', args: []);
  }

  /// `Priority`
  String get importance {
    return Intl.message('Priority', name: 'importance', desc: '', args: []);
  }

  /// `Goal`
  String get goalLabel {
    return Intl.message('Goal', name: 'goalLabel', desc: '', args: []);
  }

  /// `High`
  String get high {
    return Intl.message('High', name: 'high', desc: '', args: []);
  }

  /// `Medium`
  String get medium {
    return Intl.message('Medium', name: 'medium', desc: '', args: []);
  }

  /// `Low`
  String get low {
    return Intl.message('Low', name: 'low', desc: '', args: []);
  }

  /// `Tomorrow`
  String get tomorrow {
    return Intl.message('Tomorrow', name: 'tomorrow', desc: '', args: []);
  }

  /// `Select date and time`
  String get selectTime {
    return Intl.message(
      'Select date and time',
      name: 'selectTime',
      desc: '',
      args: [],
    );
  }

  /// `Select priority`
  String get selectImportance {
    return Intl.message(
      'Select priority',
      name: 'selectImportance',
      desc: '',
      args: [],
    );
  }

  /// `Leave empty if there is no priority`
  String get noImportanceHint {
    return Intl.message(
      'Leave empty if there is no priority',
      name: 'noImportanceHint',
      desc: '',
      args: [],
    );
  }

  /// `No tasks this week`
  String get noTasks {
    return Intl.message(
      'No tasks this week',
      name: 'noTasks',
      desc: '',
      args: [],
    );
  }

  /// `Task: `
  String get zadach {
    return Intl.message('Task: ', name: 'zadach', desc: '', args: []);
  }

  /// `Date: `
  String get dat {
    return Intl.message('Date: ', name: 'dat', desc: '', args: []);
  }

  /// `Time: `
  String get vrem {
    return Intl.message('Time: ', name: 'vrem', desc: '', args: []);
  }

  /// `Past days`
  String get prochl {
    return Intl.message('Past days', name: 'prochl', desc: '', args: []);
  }

  /// `Edit task`
  String get izmenzad {
    return Intl.message('Edit task', name: 'izmenzad', desc: '', args: []);
  }

  /// `Save`
  String get sox {
    return Intl.message('Save', name: 'sox', desc: '', args: []);
  }

  /// `Duplicate`
  String get dup {
    return Intl.message('Duplicate', name: 'dup', desc: '', args: []);
  }

  /// `Duplicate to next day`
  String get duptond {
    return Intl.message(
      'Duplicate to next day',
      name: 'duptond',
      desc: '',
      args: [],
    );
  }

  /// `Hello!`
  String get hello {
    return Intl.message('Hello!', name: 'hello', desc: '', args: []);
  }

  /// `How can I help you?`
  String get chem {
    return Intl.message(
      'How can I help you?',
      name: 'chem',
      desc: '',
      args: [],
    );
  }

  /// `Copied to clipboard`
  String get skop {
    return Intl.message(
      'Copied to clipboard',
      name: 'skop',
      desc: '',
      args: [],
    );
  }

  /// `Chat history`
  String get istorchat {
    return Intl.message('Chat history', name: 'istorchat', desc: '', args: []);
  }

  /// `New chat`
  String get newchat {
    return Intl.message('New chat', name: 'newchat', desc: '', args: []);
  }

  /// `The story is empty`
  String get istorp {
    return Intl.message(
      'The story is empty',
      name: 'istorp',
      desc: '',
      args: [],
    );
  }

  /// `New Dialogue`
  String get newdial {
    return Intl.message('New Dialogue', name: 'newdial', desc: '', args: []);
  }

  /// `Clear everything`
  String get ochistitvse {
    return Intl.message(
      'Clear everything',
      name: 'ochistitvse',
      desc: '',
      args: [],
    );
  }

  /// `History`
  String get history {
    return Intl.message('History', name: 'history', desc: '', args: []);
  }

  /// `Copy`
  String get copy {
    return Intl.message('Copy', name: 'copy', desc: '', args: []);
  }

  /// `Enter query`
  String get vvedzapros {
    return Intl.message('Enter query', name: 'vvedzapros', desc: '', args: []);
  }

  /// `Statistics`
  String get statistics {
    return Intl.message('Statistics', name: 'statistics', desc: '', args: []);
  }

  /// `morning`
  String get morn {
    return Intl.message('morning', name: 'morn', desc: '', args: []);
  }

  /// `day`
  String get day {
    return Intl.message('day', name: 'day', desc: '', args: []);
  }

  /// `evening`
  String get evn {
    return Intl.message('evening', name: 'evn', desc: '', args: []);
  }

  /// `night`
  String get night {
    return Intl.message('night', name: 'night', desc: '', args: []);
  }

  /// `monday`
  String get pn {
    return Intl.message('monday', name: 'pn', desc: '', args: []);
  }

  /// `tuesday`
  String get vt {
    return Intl.message('tuesday', name: 'vt', desc: '', args: []);
  }

  /// `wednesday`
  String get sr {
    return Intl.message('wednesday', name: 'sr', desc: '', args: []);
  }

  /// `thursday`
  String get cht {
    return Intl.message('thursday', name: 'cht', desc: '', args: []);
  }

  /// `friday`
  String get pt {
    return Intl.message('friday', name: 'pt', desc: '', args: []);
  }

  /// `saturday`
  String get sb {
    return Intl.message('saturday', name: 'sb', desc: '', args: []);
  }

  /// `sunday`
  String get vs {
    return Intl.message('sunday', name: 'vs', desc: '', args: []);
  }

  /// `day\nstreak`
  String get days {
    return Intl.message('day\nstreak', name: 'days', desc: '', args: []);
  }

  /// `productivity`
  String get produc {
    return Intl.message('productivity', name: 'produc', desc: '', args: []);
  }

  /// `productive\nday`
  String get producday {
    return Intl.message(
      'productive\nday',
      name: 'producday',
      desc: '',
      args: [],
    );
  }

  /// `peaks\nof activity`
  String get pkact {
    return Intl.message(
      'peaks\nof activity',
      name: 'pkact',
      desc: '',
      args: [],
    );
  }

  /// `closed\ntasks`
  String get zakzad {
    return Intl.message('closed\ntasks', name: 'zakzad', desc: '', args: []);
  }

  /// `Per week`
  String get znd {
    return Intl.message('Per week', name: 'znd', desc: '', args: []);
  }

  /// `Per month`
  String get zmc {
    return Intl.message('Per month', name: 'zmc', desc: '', args: []);
  }

  /// `Per year`
  String get zgd {
    return Intl.message('Per year', name: 'zgd', desc: '', args: []);
  }

  /// `productive\nmonth`
  String get producmonth {
    return Intl.message(
      'productive\nmonth',
      name: 'producmonth',
      desc: '',
      args: [],
    );
  }

  /// `january`
  String get jan1 {
    return Intl.message('january', name: 'jan1', desc: '', args: []);
  }

  /// `february`
  String get feb1 {
    return Intl.message('february', name: 'feb1', desc: '', args: []);
  }

  /// `march`
  String get mar1 {
    return Intl.message('march', name: 'mar1', desc: '', args: []);
  }

  /// `april`
  String get apr1 {
    return Intl.message('april', name: 'apr1', desc: '', args: []);
  }

  /// `may`
  String get may1 {
    return Intl.message('may', name: 'may1', desc: '', args: []);
  }

  /// `june`
  String get jun1 {
    return Intl.message('june', name: 'jun1', desc: '', args: []);
  }

  /// `jule`
  String get jul1 {
    return Intl.message('jule', name: 'jul1', desc: '', args: []);
  }

  /// `august`
  String get aug1 {
    return Intl.message('august', name: 'aug1', desc: '', args: []);
  }

  /// `september`
  String get sep1 {
    return Intl.message('september', name: 'sep1', desc: '', args: []);
  }

  /// `october`
  String get oct1 {
    return Intl.message('october', name: 'oct1', desc: '', args: []);
  }

  /// `november`
  String get nov1 {
    return Intl.message('november', name: 'nov1', desc: '', args: []);
  }

  /// `december`
  String get dec1 {
    return Intl.message('december', name: 'dec1', desc: '', args: []);
  }

  /// `More possibilities`
  String get w1 {
    return Intl.message('More possibilities', name: 'w1', desc: '', args: []);
  }

  /// `No limits. Statistics. wave AI.\nAnd all this is included in the w+ subscription.`
  String get w2 {
    return Intl.message(
      'No limits. Statistics. wave AI.\nAnd all this is included in the w+ subscription.',
      name: 'w2',
      desc: '',
      args: [],
    );
  }

  /// `Switch to w+`
  String get w3 {
    return Intl.message('Switch to w+', name: 'w3', desc: '', args: []);
  }

  /// `Subscription`
  String get sub {
    return Intl.message('Subscription', name: 'sub', desc: '', args: []);
  }

  /// `What's included in the subscription:`
  String get chtvhd {
    return Intl.message(
      'What\'s included in the subscription:',
      name: 'chtvhd',
      desc: '',
      args: [],
    );
  }

  /// ` - Statistics with Strike Mode`
  String get stsandudr {
    return Intl.message(
      ' - Statistics with Strike Mode',
      name: 'stsandudr',
      desc: '',
      args: [],
    );
  }

  /// ` - Unlimited tasks and goals`
  String get bez {
    return Intl.message(
      ' - Unlimited tasks and goals',
      name: 'bez',
      desc: '',
      args: [],
    );
  }

  /// `Learn more about w+`
  String get izuch {
    return Intl.message(
      'Learn more about w+',
      name: 'izuch',
      desc: '',
      args: [],
    );
  }

  /// `Select a plan:`
  String get vbtar {
    return Intl.message('Select a plan:', name: 'vbtar', desc: '', args: []);
  }

  /// `Auto-renewal`
  String get avtprod {
    return Intl.message('Auto-renewal', name: 'avtprod', desc: '', args: []);
  }

  /// `Pay`
  String get oplt {
    return Intl.message('Pay', name: 'oplt', desc: '', args: []);
  }

  /// `mon`
  String get pn2 {
    return Intl.message('mon', name: 'pn2', desc: '', args: []);
  }

  /// `tue`
  String get vt2 {
    return Intl.message('tue', name: 'vt2', desc: '', args: []);
  }

  /// `wed`
  String get sr2 {
    return Intl.message('wed', name: 'sr2', desc: '', args: []);
  }

  /// `thu`
  String get cht2 {
    return Intl.message('thu', name: 'cht2', desc: '', args: []);
  }

  /// `fri`
  String get pt2 {
    return Intl.message('fri', name: 'pt2', desc: '', args: []);
  }

  /// `sat`
  String get sb2 {
    return Intl.message('sat', name: 'sb2', desc: '', args: []);
  }

  /// `sun`
  String get vs2 {
    return Intl.message('sun', name: 'vs2', desc: '', args: []);
  }

  /// `activity overview`
  String get obzorak {
    return Intl.message(
      'activity overview',
      name: 'obzorak',
      desc: '',
      args: [],
    );
  }

  /// `Payment method`
  String get spsbpolt {
    return Intl.message('Payment method', name: 'spsbpolt', desc: '', args: []);
  }

  /// `Active`
  String get aktiv {
    return Intl.message('Active', name: 'aktiv', desc: '', args: []);
  }

  /// `End date - `
  String get okonchn {
    return Intl.message('End date - ', name: 'okonchn', desc: '', args: []);
  }

  /// `wave reminder`
  String get pushTitle {
    return Intl.message('wave reminder', name: 'pushTitle', desc: '', args: []);
  }

  /// `You have a scheduled task`
  String get pushBody {
    return Intl.message(
      'You have a scheduled task',
      name: 'pushBody',
      desc: '',
      args: [],
    );
  }

  /// `Devices`
  String get devTitle {
    return Intl.message('Devices', name: 'devTitle', desc: '', args: []);
  }

  /// `This device`
  String get devThis {
    return Intl.message('This device', name: 'devThis', desc: '', args: []);
  }

  /// `Terminate all other sessions`
  String get devEndOthers {
    return Intl.message(
      'Terminate all other sessions',
      name: 'devEndOthers',
      desc: '',
      args: [],
    );
  }

  /// `Terminate all other sessions? You will need to sign in again on those devices.`
  String get devEndOthersConfirm {
    return Intl.message(
      'Terminate all other sessions? You will need to sign in again on those devices.',
      name: 'devEndOthersConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Active sessions`
  String get devActive {
    return Intl.message(
      'Active sessions',
      name: 'devActive',
      desc: '',
      args: [],
    );
  }

  /// `No other active sessions`
  String get devNoOthers {
    return Intl.message(
      'No other active sessions',
      name: 'devNoOthers',
      desc: '',
      args: [],
    );
  }

  /// `online`
  String get devOnline {
    return Intl.message('online', name: 'devOnline', desc: '', args: []);
  }

  /// `Terminate session`
  String get devEnd {
    return Intl.message(
      'Terminate session',
      name: 'devEnd',
      desc: '',
      args: [],
    );
  }

  /// `Terminate this session? You will need to sign in again on that device.`
  String get devEndConfirm {
    return Intl.message(
      'Terminate this session? You will need to sign in again on that device.',
      name: 'devEndConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Automatically terminate inactive sessions after`
  String get devAutoEnd {
    return Intl.message(
      'Automatically terminate inactive sessions after',
      name: 'devAutoEnd',
      desc: '',
      args: [],
    );
  }

  /// `1 week`
  String get devWeek1 {
    return Intl.message('1 week', name: 'devWeek1', desc: '', args: []);
  }

  /// `1 month`
  String get devMonth1 {
    return Intl.message('1 month', name: 'devMonth1', desc: '', args: []);
  }

  /// `3 months`
  String get devMonth3 {
    return Intl.message('3 months', name: 'devMonth3', desc: '', args: []);
  }

  /// `6 months`
  String get devMonth6 {
    return Intl.message('6 months', name: 'devMonth6', desc: '', args: []);
  }

  /// `Country`
  String get devCountry {
    return Intl.message('Country', name: 'devCountry', desc: '', args: []);
  }

  /// `First sign-in`
  String get devCreated {
    return Intl.message(
      'First sign-in',
      name: 'devCreated',
      desc: '',
      args: [],
    );
  }

  /// `Last activity`
  String get devLastSeen {
    return Intl.message(
      'Last activity',
      name: 'devLastSeen',
      desc: '',
      args: [],
    );
  }

  /// `On`
  String get devNotifOn {
    return Intl.message('On', name: 'devNotifOn', desc: '', args: []);
  }

  /// `Off`
  String get devNotifOff {
    return Intl.message('Off', name: 'devNotifOff', desc: '', args: []);
  }

  /// `Couldn't load sessions`
  String get devUnavailable {
    return Intl.message(
      'Couldn\'t load sessions',
      name: 'devUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Unknown`
  String get devUnknown {
    return Intl.message('Unknown', name: 'devUnknown', desc: '', args: []);
  }

  /// `New sign-in: {name}, {country}. Was it you?`
  String bnNewLogin(Object name, Object country) {
    return Intl.message(
      'New sign-in: $name, $country. Was it you?',
      name: 'bnNewLogin',
      desc: '',
      args: [name, country],
    );
  }

  /// `New sign-in: {name}. Was it you?`
  String bnNewLoginNoCountry(Object name) {
    return Intl.message(
      'New sign-in: $name. Was it you?',
      name: 'bnNewLoginNoCountry',
      desc: '',
      args: [name],
    );
  }

  /// `No, terminate session`
  String get bnNo {
    return Intl.message(
      'No, terminate session',
      name: 'bnNo',
      desc: '',
      args: [],
    );
  }

  /// `{days, plural, one{Your Plus subscription ends in {days} day} other{Your Plus subscription ends in {days} days}}`
  String bnSubSoon(num days) {
    return Intl.plural(
      days,
      one: 'Your Plus subscription ends in $days day',
      other: 'Your Plus subscription ends in $days days',
      name: 'bnSubSoon',
      desc: '',
      args: [days],
    );
  }

  /// `Your Plus subscription ends today`
  String get bnSubToday {
    return Intl.message(
      'Your Plus subscription ends today',
      name: 'bnSubToday',
      desc: '',
      args: [],
    );
  }

  /// `Your Plus subscription has ended`
  String get bnSubEnded {
    return Intl.message(
      'Your Plus subscription has ended',
      name: 'bnSubEnded',
      desc: '',
      args: [],
    );
  }

  /// `Renew`
  String get bnRenew {
    return Intl.message('Renew', name: 'bnRenew', desc: '', args: []);
  }

  /// `Go`
  String get bnOpen {
    return Intl.message('Go', name: 'bnOpen', desc: '', args: []);
  }

  /// `you can skip`
  String get canSkip {
    return Intl.message('you can skip', name: 'canSkip', desc: '', args: []);
  }

  /// `by which you want to save`
  String get moneyDateSub {
    return Intl.message(
      'by which you want to save',
      name: 'moneyDateSub',
      desc: '',
      args: [],
    );
  }

  /// `Savings ready`
  String get moneyReady {
    return Intl.message(
      'Savings ready',
      name: 'moneyReady',
      desc: '',
      args: [],
    );
  }

  /// `swipe to add`
  String get swipeToAdd {
    return Intl.message('swipe to add', name: 'swipeToAdd', desc: '', args: []);
  }

  /// `by which you want to achieve it`
  String get goalDateSub {
    return Intl.message(
      'by which you want to achieve it',
      name: 'goalDateSub',
      desc: '',
      args: [],
    );
  }

  /// `Goal ready`
  String get goalReady {
    return Intl.message('Goal ready', name: 'goalReady', desc: '', args: []);
  }

  /// `Couldn't save the goal. Please try again.`
  String get saveGoalFail {
    return Intl.message(
      'Couldn\'t save the goal. Please try again.',
      name: 'saveGoalFail',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't find the goal card on the home screen.`
  String get goalCardNotFound {
    return Intl.message(
      'Couldn\'t find the goal card on the home screen.',
      name: 'goalCardNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Add goal`
  String get addGoal {
    return Intl.message('Add goal', name: 'addGoal', desc: '', args: []);
  }

  /// `Select date`
  String get selectDate {
    return Intl.message('Select date', name: 'selectDate', desc: '', args: []);
  }

  /// `Done`
  String get done {
    return Intl.message('Done', name: 'done', desc: '', args: []);
  }

  /// `Telegram Stars`
  String get tgStars {
    return Intl.message('Telegram Stars', name: 'tgStars', desc: '', args: []);
  }

  /// `Reading…`
  String get aiReading {
    return Intl.message('Reading…', name: 'aiReading', desc: '', args: []);
  }

  /// `Thinking…`
  String get aiThinking {
    return Intl.message('Thinking…', name: 'aiThinking', desc: '', args: []);
  }

  /// `Tip`
  String get tipLabel {
    return Intl.message('Tip', name: 'tipLabel', desc: '', args: []);
  }

  /// `Tip {current} of {total}`
  String tipOf(Object current, Object total) {
    return Intl.message(
      'Tip $current of $total',
      name: 'tipOf',
      desc: '',
      args: [current, total],
    );
  }

  /// `Explore`
  String get exploreTip {
    return Intl.message('Explore', name: 'exploreTip', desc: '', args: []);
  }

  /// `API permissions`
  String get apiPerms {
    return Intl.message(
      'API permissions',
      name: 'apiPerms',
      desc: '',
      args: [],
    );
  }

  /// `Choose what your Ai assistant can do with your WAVE account.`
  String get apiPermsDesc {
    return Intl.message(
      'Choose what your Ai assistant can do with your WAVE account.',
      name: 'apiPermsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Read`
  String get permRead {
    return Intl.message('Read', name: 'permRead', desc: '', args: []);
  }

  /// `Write`
  String get permWrite {
    return Intl.message('Write', name: 'permWrite', desc: '', args: []);
  }

  /// `Read goals`
  String get permReadGoals {
    return Intl.message(
      'Read goals',
      name: 'permReadGoals',
      desc: '',
      args: [],
    );
  }

  /// `View regular and money goals`
  String get permReadGoalsDesc {
    return Intl.message(
      'View regular and money goals',
      name: 'permReadGoalsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Read tasks`
  String get permReadTasks {
    return Intl.message(
      'Read tasks',
      name: 'permReadTasks',
      desc: '',
      args: [],
    );
  }

  /// `View your tasks and planner`
  String get permReadTasksDesc {
    return Intl.message(
      'View your tasks and planner',
      name: 'permReadTasksDesc',
      desc: '',
      args: [],
    );
  }

  /// `Read statistics`
  String get permReadStats {
    return Intl.message(
      'Read statistics',
      name: 'permReadStats',
      desc: '',
      args: [],
    );
  }

  /// `View your progress`
  String get permReadStatsDesc {
    return Intl.message(
      'View your progress',
      name: 'permReadStatsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Manage goals`
  String get permWriteGoals {
    return Intl.message(
      'Manage goals',
      name: 'permWriteGoals',
      desc: '',
      args: [],
    );
  }

  /// `Create, edit, delete and pin goals`
  String get permWriteGoalsDesc {
    return Intl.message(
      'Create, edit, delete and pin goals',
      name: 'permWriteGoalsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Manage tasks`
  String get permWriteTasks {
    return Intl.message(
      'Manage tasks',
      name: 'permWriteTasks',
      desc: '',
      args: [],
    );
  }

  /// `Create, edit, delete and complete tasks`
  String get permWriteTasksDesc {
    return Intl.message(
      'Create, edit, delete and complete tasks',
      name: 'permWriteTasksDesc',
      desc: '',
      args: [],
    );
  }

  /// `API key ready`
  String get apiKeyReady {
    return Intl.message(
      'API key ready',
      name: 'apiKeyReady',
      desc: '',
      args: [],
    );
  }

  /// `Saved securely on this device and copied to your clipboard.`
  String get apiKeyReadyDesc {
    return Intl.message(
      'Saved securely on this device and copied to your clipboard.',
      name: 'apiKeyReadyDesc',
      desc: '',
      args: [],
    );
  }

  /// `Failed to generate API Key`
  String get apiKeyFail {
    return Intl.message(
      'Failed to generate API Key',
      name: 'apiKeyFail',
      desc: '',
      args: [],
    );
  }

  /// `wave API`
  String get waveApi {
    return Intl.message('wave API', name: 'waveApi', desc: '', args: []);
  }

  /// `Connect external Ai to wave`
  String get waveApiSubtitle {
    return Intl.message(
      'Connect external Ai to wave',
      name: 'waveApiSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Off`
  String get apiStatusOff {
    return Intl.message('Off', name: 'apiStatusOff', desc: '', args: []);
  }

  /// `Active`
  String get apiStatusActive {
    return Intl.message('Active', name: 'apiStatusActive', desc: '', args: []);
  }

  /// `Personal API key`
  String get personalApiKey {
    return Intl.message(
      'Personal API key',
      name: 'personalApiKey',
      desc: '',
      args: [],
    );
  }

  /// `No API key yet`
  String get noApiKeyYet {
    return Intl.message(
      'No API key yet',
      name: 'noApiKeyYet',
      desc: '',
      args: [],
    );
  }

  /// `Generate API key`
  String get generateApiKey {
    return Intl.message(
      'Generate API key',
      name: 'generateApiKey',
      desc: '',
      args: [],
    );
  }

  /// `Regenerate API key`
  String get regenerateApiKey {
    return Intl.message(
      'Regenerate API key',
      name: 'regenerateApiKey',
      desc: '',
      args: [],
    );
  }

  /// `Share with Ai`
  String get shareWithAi {
    return Intl.message(
      'Share with Ai',
      name: 'shareWithAi',
      desc: '',
      args: [],
    );
  }

  /// `Copy MCP config`
  String get copyMcpConfig {
    return Intl.message(
      'Copy MCP config',
      name: 'copyMcpConfig',
      desc: '',
      args: [],
    );
  }

  /// `Claude Desktop, Cursor, VS Code…`
  String get copyMcpHint {
    return Intl.message(
      'Claude Desktop, Cursor, VS Code…',
      name: 'copyMcpHint',
      desc: '',
      args: [],
    );
  }

  /// `Copy CLI setup`
  String get copyCliSetup {
    return Intl.message(
      'Copy CLI setup',
      name: 'copyCliSetup',
      desc: '',
      args: [],
    );
  }

  /// `Claude Code, Codex`
  String get copyCliHint {
    return Intl.message(
      'Claude Code, Codex',
      name: 'copyCliHint',
      desc: '',
      args: [],
    );
  }

  /// `Copy ChatGPT Actions setup`
  String get copyChatgptSetup {
    return Intl.message(
      'Copy ChatGPT Actions setup',
      name: 'copyChatgptSetup',
      desc: '',
      args: [],
    );
  }

  /// `Custom GPT in browser`
  String get copyChatgptHint {
    return Intl.message(
      'Custom GPT in browser',
      name: 'copyChatgptHint',
      desc: '',
      args: [],
    );
  }

  /// `Copy Ai setup`
  String get copyAiSetup {
    return Intl.message(
      'Copy Ai setup',
      name: 'copyAiSetup',
      desc: '',
      args: [],
    );
  }

  /// `Paste into an Ai chat`
  String get copyAiHint {
    return Intl.message(
      'Paste into an Ai chat',
      name: 'copyAiHint',
      desc: '',
      args: [],
    );
  }

  /// `Keep your API key private. Anyone with access to it may access your wave account.`
  String get apiKeyPrivacy {
    return Intl.message(
      'Keep your API key private. Anyone with access to it may access your wave account.',
      name: 'apiKeyPrivacy',
      desc: '',
      args: [],
    );
  }

  /// `This API is intended for third-party Ai clients and external services that can connect to wave.`
  String get apiFooter {
    return Intl.message(
      'This API is intended for third-party Ai clients and external services that can connect to wave.',
      name: 'apiFooter',
      desc: '',
      args: [],
    );
  }

  /// `WAVE AI setup copied`
  String get aiSetupCopied {
    return Intl.message(
      'WAVE AI setup copied',
      name: 'aiSetupCopied',
      desc: '',
      args: [],
    );
  }

  /// `ChatGPT Actions setup copied`
  String get chatgptSetupCopied {
    return Intl.message(
      'ChatGPT Actions setup copied',
      name: 'chatgptSetupCopied',
      desc: '',
      args: [],
    );
  }

  /// `CLI setup copied`
  String get cliSetupCopied {
    return Intl.message(
      'CLI setup copied',
      name: 'cliSetupCopied',
      desc: '',
      args: [],
    );
  }

  /// `WAVE MCP config copied`
  String get mcpConfigCopied {
    return Intl.message(
      'WAVE MCP config copied',
      name: 'mcpConfigCopied',
      desc: '',
      args: [],
    );
  }

  /// `Goal done`
  String get tipGoalDone {
    return Intl.message('Goal done', name: 'tipGoalDone', desc: '', args: []);
  }

  /// `Great work. Lock the habit in: start a similar goal at the same pace.`
  String get tipGoalDoneBody {
    return Intl.message(
      'Great work. Lock the habit in: start a similar goal at the same pace.',
      name: 'tipGoalDoneBody',
      desc: '',
      args: [],
    );
  }

  /// `Almost there`
  String get tipAlmostThere {
    return Intl.message(
      'Almost there',
      name: 'tipAlmostThere',
      desc: '',
      args: [],
    );
  }

  /// `{pct}% left. Finish 1–2 tasks today to close it out.`
  String tipAlmostThereBody(Object pct) {
    return Intl.message(
      '$pct% left. Finish 1–2 tasks today to close it out.',
      name: 'tipAlmostThereBody',
      desc: '',
      args: [pct],
    );
  }

  /// `Break it down`
  String get tipBreakDown {
    return Intl.message(
      'Break it down',
      name: 'tipBreakDown',
      desc: '',
      args: [],
    );
  }

  /// `Add 3 small tasks for this week — the goal becomes tangible.`
  String get tipBreakDownBody {
    return Intl.message(
      'Add 3 small tasks for this week — the goal becomes tangible.',
      name: 'tipBreakDownBody',
      desc: '',
      args: [],
    );
  }

  /// `Need a next step`
  String get tipNeedNextStep {
    return Intl.message(
      'Need a next step',
      name: 'tipNeedNextStep',
      desc: '',
      args: [],
    );
  }

  /// `Tasks are done but progress is {pct}%. Add a new step to keep momentum.`
  String tipNeedNextStepBody(Object pct) {
    return Intl.message(
      'Tasks are done but progress is $pct%. Add a new step to keep momentum.',
      name: 'tipNeedNextStepBody',
      desc: '',
      args: [pct],
    );
  }

  /// `Deadline passed`
  String get tipDeadlinePassed {
    return Intl.message(
      'Deadline passed',
      name: 'tipDeadlinePassed',
      desc: '',
      args: [],
    );
  }

  /// `Update the date or speed up. A short realistic deadline beats an endless one.`
  String get tipDeadlinePassedBody {
    return Intl.message(
      'Update the date or speed up. A short realistic deadline beats an endless one.',
      name: 'tipDeadlinePassedBody',
      desc: '',
      args: [],
    );
  }

  /// `Deadline soon`
  String get tipDeadlineSoon {
    return Intl.message(
      'Deadline soon',
      name: 'tipDeadlineSoon',
      desc: '',
      args: [],
    );
  }

  /// `{days} days left, progress {pct}%. Pick one key task for today.`
  String tipDeadlineSoonBody(Object days, Object pct) {
    return Intl.message(
      '$days days left, progress $pct%. Pick one key task for today.',
      name: 'tipDeadlineSoonBody',
      desc: '',
      args: [days, pct],
    );
  }

  /// `Behind pace`
  String get tipBehindPace {
    return Intl.message(
      'Behind pace',
      name: 'tipBehindPace',
      desc: '',
      args: [],
    );
  }

  /// `{days} days left. Small daily steps catch up faster than big bursts.`
  String tipBehindPaceBody(Object days) {
    return Intl.message(
      '$days days left. Small daily steps catch up faster than big bursts.',
      name: 'tipBehindPaceBody',
      desc: '',
      args: [days],
    );
  }

  /// `Keep the rhythm`
  String get tipKeepRhythm {
    return Intl.message(
      'Keep the rhythm',
      name: 'tipKeepRhythm',
      desc: '',
      args: [],
    );
  }

  /// `Progress {pct}%. One small step today beats a perfect plan.`
  String tipKeepRhythmBody(Object pct) {
    return Intl.message(
      'Progress $pct%. One small step today beats a perfect plan.',
      name: 'tipKeepRhythmBody',
      desc: '',
      args: [pct],
    );
  }

  /// `Target reached`
  String get tipTargetReached {
    return Intl.message(
      'Target reached',
      name: 'tipTargetReached',
      desc: '',
      args: [],
    );
  }

  /// `You hit the target. Celebrate it, then set the next money milestone.`
  String get tipTargetReachedBody {
    return Intl.message(
      'You hit the target. Celebrate it, then set the next money milestone.',
      name: 'tipTargetReachedBody',
      desc: '',
      args: [],
    );
  }

  /// `At your pace`
  String get tipAtYourPace {
    return Intl.message(
      'At your pace',
      name: 'tipAtYourPace',
      desc: '',
      args: [],
    );
  }

  /// `Avg deposit ≈ {avg}. About {count} more like that.`
  String tipAtYourPaceBody(Object avg, Object count) {
    return Intl.message(
      'Avg deposit ≈ $avg. About $count more like that.',
      name: 'tipAtYourPaceBody',
      desc: '',
      args: [avg, count],
    );
  }

  /// `First deposit`
  String get tipFirstDeposit {
    return Intl.message(
      'First deposit',
      name: 'tipFirstDeposit',
      desc: '',
      args: [],
    );
  }

  /// `Start with a small amount today — the habit matters more than size.`
  String get tipFirstDepositBody {
    return Intl.message(
      'Start with a small amount today — the habit matters more than size.',
      name: 'tipFirstDepositBody',
      desc: '',
      args: [],
    );
  }

  /// `{left} left. Update the date or raise regular deposits.`
  String tipDeadlinePassedMoneyBody(Object left) {
    return Intl.message(
      '$left left. Update the date or raise regular deposits.',
      name: 'tipDeadlinePassedMoneyBody',
      desc: '',
      args: [left],
    );
  }

  /// `Due today`
  String get tipDueToday {
    return Intl.message('Due today', name: 'tipDueToday', desc: '', args: []);
  }

  /// `{left} to go. Any deposit today still moves the needle.`
  String tipDueTodayBody(Object left) {
    return Intl.message(
      '$left to go. Any deposit today still moves the needle.',
      name: 'tipDueTodayBody',
      desc: '',
      args: [left],
    );
  }

  /// `Plan to date`
  String get tipPlanToDate {
    return Intl.message(
      'Plan to date',
      name: 'tipPlanToDate',
      desc: '',
      args: [],
    );
  }

  /// `{days} days left. ≈ {perDay}/day (progress {pct}%).`
  String tipPlanToDateBody(Object days, Object perDay, Object pct) {
    return Intl.message(
      '$days days left. ≈ $perDay/day (progress $pct%).',
      name: 'tipPlanToDateBody',
      desc: '',
      args: [days, perDay, pct],
    );
  }

  /// `Steady deposits`
  String get tipSteadyDeposits {
    return Intl.message(
      'Steady deposits',
      name: 'tipSteadyDeposits',
      desc: '',
      args: [],
    );
  }

  /// `Progress {pct}%. Consistency beats rare big deposits.`
  String tipSteadyDepositsBody(Object pct) {
    return Intl.message(
      'Progress $pct%. Consistency beats rare big deposits.',
      name: 'tipSteadyDepositsBody',
      desc: '',
      args: [pct],
    );
  }

  /// `Quiet so far`
  String get tipQuietSoFar {
    return Intl.message(
      'Quiet so far',
      name: 'tipQuietSoFar',
      desc: '',
      args: [],
    );
  }

  /// `No tasks in this period yet. Add 2–3 in the planner to wake stats up.`
  String get tipQuietSoFarBody {
    return Intl.message(
      'No tasks in this period yet. Add 2–3 in the planner to wake stats up.',
      name: 'tipQuietSoFarBody',
      desc: '',
      args: [],
    );
  }

  /// `Strong period`
  String get tipStrongPeriod {
    return Intl.message(
      'Strong period',
      name: 'tipStrongPeriod',
      desc: '',
      args: [],
    );
  }

  /// `Productivity {pct}%. Peak: {peak}, best day: {day}. Keep this rhythm.`
  String tipStrongPeriodBody(Object pct, Object peak, Object day) {
    return Intl.message(
      'Productivity $pct%. Peak: $peak, best day: $day. Keep this rhythm.',
      name: 'tipStrongPeriodBody',
      desc: '',
      args: [pct, peak, day],
    );
  }

  /// `Too much open`
  String get tipTooMuchOpen {
    return Intl.message(
      'Too much open',
      name: 'tipTooMuchOpen',
      desc: '',
      args: [],
    );
  }

  /// `Closed {done} of {total}. Cut the list or reschedule extras — fewer tasks, higher finish rate.`
  String tipTooMuchOpenBody(Object done, Object total) {
    return Intl.message(
      'Closed $done of $total. Cut the list or reschedule extras — fewer tasks, higher finish rate.',
      name: 'tipTooMuchOpenBody',
      desc: '',
      args: [done, total],
    );
  }

  /// `Streak mode`
  String get tipStreakMode {
    return Intl.message(
      'Streak mode',
      name: 'tipStreakMode',
      desc: '',
      args: [],
    );
  }

  /// `{days}-day streak. Don’t break it: one small task today is enough.`
  String tipStreakModeBody(Object days) {
    return Intl.message(
      '$days-day streak. Don’t break it: one small task today is enough.',
      name: 'tipStreakModeBody',
      desc: '',
      args: [days],
    );
  }

  /// `Period tip`
  String get tipPeriodTip {
    return Intl.message('Period tip', name: 'tipPeriodTip', desc: '', args: []);
  }

  /// `Productivity {pct}%. You’re usually stronger in “{peak}” — schedule important work then.`
  String tipPeriodTipBody(Object pct, Object peak) {
    return Intl.message(
      'Productivity $pct%. You’re usually stronger in “$peak” — schedule important work then.',
      name: 'tipPeriodTipBody',
      desc: '',
      args: [pct, peak],
    );
  }

  /// `Unfinished tasks`
  String get unfinishedTasks {
    return Intl.message(
      'Unfinished tasks',
      name: 'unfinishedTasks',
      desc: '',
      args: [],
    );
  }

  /// `No unfinished tasks`
  String get noUnfinishedTasks {
    return Intl.message(
      'No unfinished tasks',
      name: 'noUnfinishedTasks',
      desc: '',
      args: [],
    );
  }

  /// `Select payment method`
  String get selectPaymentMethod {
    return Intl.message(
      'Select payment method',
      name: 'selectPaymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `OK`
  String get ok {
    return Intl.message('OK', name: 'ok', desc: '', args: []);
  }

  /// `1 year`
  String get planYear {
    return Intl.message('1 year', name: 'planYear', desc: '', args: []);
  }

  /// `{count} month`
  String planMonths(Object count) {
    return Intl.message(
      '$count month',
      name: 'planMonths',
      desc: '',
      args: [count],
    );
  }

  /// `{price} ⭐️/mo`
  String pricePerMo(Object price) {
    return Intl.message(
      '$price ⭐️/mo',
      name: 'pricePerMo',
      desc: '',
      args: [price],
    );
  }

  /// `{count} Stars`
  String starsTotal(Object count) {
    return Intl.message(
      '$count Stars',
      name: 'starsTotal',
      desc: '',
      args: [count],
    );
  }

  /// `wave Ai`
  String get waveAi {
    return Intl.message('wave Ai', name: 'waveAi', desc: '', args: []);
  }

  /// `Help me with this tip: {tip}`
  String askAboutTip(Object tip) {
    return Intl.message(
      'Help me with this tip: $tip',
      name: 'askAboutTip',
      desc: '',
      args: [tip],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'be'),
      Locale.fromSubtags(languageCode: 'de'),
      Locale.fromSubtags(languageCode: 'es'),
      Locale.fromSubtags(languageCode: 'fr'),
      Locale.fromSubtags(languageCode: 'hi'),
      Locale.fromSubtags(languageCode: 'id'),
      Locale.fromSubtags(languageCode: 'it'),
      Locale.fromSubtags(languageCode: 'ja'),
      Locale.fromSubtags(languageCode: 'kk'),
      Locale.fromSubtags(languageCode: 'ko'),
      Locale.fromSubtags(languageCode: 'nl'),
      Locale.fromSubtags(languageCode: 'pl'),
      Locale.fromSubtags(languageCode: 'pt'),
      Locale.fromSubtags(languageCode: 'ru'),
      Locale.fromSubtags(languageCode: 'sv'),
      Locale.fromSubtags(languageCode: 'th'),
      Locale.fromSubtags(languageCode: 'tr'),
      Locale.fromSubtags(languageCode: 'uk'),
      Locale.fromSubtags(languageCode: 'vi'),
      Locale.fromSubtags(languageCode: 'zh'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
