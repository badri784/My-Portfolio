# Ahmed Elbadri — Flutter Web Portfolio

## Run
```bash
flutter create . --platforms web      # one time, generates /web
flutter pub get
flutter run -d chrome
```

## Build & deploy
```bash
flutter build web --release
# upload build/web to Netlify / GitHub Pages / Firebase Hosting
```

## Structure
```
lib/
  main.dart
  app.dart
  core/            # shared across the whole app
    constants/     app_info.dart
    theme/         app_palette, app_theme, theme_cubit
    utils/         responsive, section_keys, url_helper
    widgets/       app_button, tag_chip, reveal, section_*, theme_switch
  features/        # each feature owns its own data, models, widgets
    home/          home_page + nav_bar + footer
    hero/          hero_section + stats_row + code_card
    projects/      model + data + section + project_card
    skills/        data + section + skill_group_card
    education/     data + section + info_card
    contact/       cubit + section + contact_form
```
