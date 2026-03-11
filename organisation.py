import os
import shutil
import random

SOURCE_DIR = "data/raw/train"
DEST_DIR = "data/processed/"

train_ratio = 0.7
val_ratio = 0.15
test_ratio = 0.15

classes = os.listdir(SOURCE_DIR)

for cls in classes:

    cls_path = os.path.join(SOURCE_DIR, cls)
    images = os.listdir(cls_path)

    random.shuffle(images)

    n = len(images)
    n_train = int(n * train_ratio)
    n_val = int(n * val_ratio)

    train_imgs = images[:n_train]
    val_imgs = images[n_train:n_train+n_val]
    test_imgs = images[n_train+n_val:]

    for split, split_imgs in zip(
        ["train", "val", "test"],
        [train_imgs, val_imgs, test_imgs]
    ):

        dest_path = os.path.join(DEST_DIR, split, cls)
        os.makedirs(dest_path, exist_ok=True)

        for img in split_imgs:

            src = os.path.join(cls_path, img)
            dst = os.path.join(dest_path, img)

            shutil.copy(src, dst)

print("Dataset organisé avec succès")