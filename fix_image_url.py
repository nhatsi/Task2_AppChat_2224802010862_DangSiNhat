from pathlib import Path

p = Path("lib/futures/presentation/widgets/profile_widget.dart")
s = p.read_text(encoding="utf-8")
s = s.replace(
    "if (imageUrl == null) {",
    "if (imageUrl == null || imageUrl.trim().isEmpty) {"
)
p.write_text(s, encoding="utf-8")


p = Path("lib/futures/presentation/pages/create_group_page.dart")
s = p.read_text(encoding="utf-8")

s = s.replace(
    "final TextEditingController _groupNameController = TextEditingController();",
    """final TextEditingController _groupNameController = TextEditingController();
  final TextEditingController _groupImageUrlController = TextEditingController();"""
)

s = s.replace(
    "_groupNameController.dispose();",
    """_groupImageUrlController.dispose();
    _groupNameController.dispose();"""
)

s = s.replace(
    "child: profileWidget(image: _image)),",
    """child: profileWidget(
                            imageUrl: _groupImageUrlController.text.trim(),
                            image: _image)), """
)

s = s.replace(
    """const SizedBox(
              height: 17,
            ),
            TextFormFieldWidget(
              controller: _groupNameController,""",
    """const SizedBox(
              height: 17,
            ),
            TextFormFieldWidget(
              controller: _groupImageUrlController,
              type: TextInputType.url,
              hintText: 'group image url',
              prefixIcon: Icons.link,
              obscureText: false,
            ),
            const SizedBox(
              height: 10,
            ),
            TextFormFieldWidget(
              controller: _groupNameController,"""
)

s = s.replace(
    "groupProfileImage: _profileUrl!,",
    """groupProfileImage: _groupImageUrlController.text.trim().isNotEmpty
              ? _groupImageUrlController.text.trim()
              : (_profileUrl ?? "https://picsum.photos/300"),"""
)

s = s.replace(
    "_groupNameController.clear();",
    """_groupImageUrlController.clear();
      _groupNameController.clear();"""
)

p.write_text(s, encoding="utf-8")

print("DONE")
