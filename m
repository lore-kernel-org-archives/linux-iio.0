Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069255;
	b=DCLGUNYOV9nzZVQmr14ooRarJvwR7yDqhMusZMM7OuJbM7t69uad6gZ8PXXLYQL9G3Z1
	 jtbww1W0wFVH0IINtbXWpBytk0OfKrDLu6pasoEleOk6t4HpuQ2Qe6K5f6bF55ZPiH3gu
	 WyykiZuFBUE1bUhNcfX9mludhooLb4eQoWv6Uc8RDdBaIxkLu2eJQxCg2tADcLYg6vnB5
	 BwbGx3o/WXVspp+9dLCw0jqfF1+CyN8tVs559B9rgyRd0VBMqcLR44H4honKvQuj96mlU
	 DUYUPQhZ2y9D3ppg97b8USLzx1MlTs8H3rz6/5qf44k1GcDejOM6B0hqWhMrduUmKWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=53teCMfpGTORTwyxdFxshmd8GU0pGt1QomD+4/oLTuY=;
	b=klnFFQ6UYu0/QPKw+HThXlQ4Wyop2p1Jj+TXaJw+TxrNazWz2vjvYzpZr7yokTq1hxLz
	 JXd3m6/NxzLjCfzlHZ2Jf2rOopssbrQQO8WeFTfV7XltngpNvcsxyAn0OdmLY7+Ybe9Rz
	 HTDz3y7yH+3WQ7VI4lBEnfVi8acmcp0/reC2kLtikk4n9+bN23dB6yztEEHZkrRQ7/0kW
	 RKlSnA5wrA4p/MCZ8/8/6Cnmu8Y1A5QwP11TGij2Ph4LydCIUuQfwpa68jnirBTDQe+aw
	 T7LnZMqZEVg+3BAv6Z8UyxMmwCfRgTC1yVTwmGaQugw0hk8SSdoWEFxbFdbxA/yfJQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQo4fH12;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3A5606A334
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 09:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3A5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQo4fH12
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso1552937e87.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 01:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069254; x=1797674054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=53teCMfpGTORTwyxdFxshmd8GU0pGt1QomD+4/oLTuY=;
        b=VQo4fH12PBQkmOtaCeYep62YVtvtDJFZszOpGp+AtEJ8Ropku4ba176kFVop7GnptX
         rp8cxm0lGwBT5suVAhwFsjhBfkh6bthefl0F1l0aoWzmosaufgjqRPx7TQkEwiullh2L
         Je99dEIgrZ9bt9JWz36FVuZP4hEWX9znSr1Q6dhGvB7zcFGwSG7zPVFrNJ8diOHRvYLT
         jgsrY8k7k/lNI5pJr0QI6DOL/s4Z8hzq2goMyaFxYMAjWMxKeN889WOZ3socpWD087dS
         EwdSUv3it9c/k+Ak/zNhetH+x63WxNHO3VyKXcs6WdQDe9dEGhMZvpJeVZv6IKebVsOI
         glPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069254; x=1797674054;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=53teCMfpGTORTwyxdFxshmd8GU0pGt1QomD+4/oLTuY=;
        b=Gn3qAxUtKlJxv2I0iz/5pkGtpuyuQilkq/+Pz1HKwKywDNnZoIvljgCvWX+Jqy+eNK
         BvCuW5ANTx5zd06tQuzjHn+PX73qYa3zsV39JjbPmrkvXmUnCL+unaAPBlfNyDsjrCrL
         kY0E40/QrgtDXsCCTEyY8dn05SwYxI51ZYSFIl9WPSZs7ENNdjF1w7x8cKKkJF6n57ax
         SP96W7/kj3AEhnuM3aWfGx3aeg3eSDD13QZu/Ck3SWzie6muPCOscKrshFCW5ybarNfb
         bDPVz/qcoY8cJooT0jPmskyavl573WPbOcf6Rn1KnjUzXVYeyu0E2FElRAkJiTcc6gKJ
         Et8A==
X-Forwarded-Encrypted: i=1; AL+hErEnKPZOtaQMIu15WezvAhayvXzhwfFw2UvVVemSjtBs/4w8xU2UAURDqNErGvg2FBoB8sYdWYDz2f0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgqmg1k+/VyZWRJIPisX+oWIlS5TCMmRT8ollynxhy7haluBJk
	x6vqy3av/7zwUl4dPlz3TdowIE31vlvQs0QE1QgRaC+ajQwKuDJoUi+8
X-Gm-Gg: AZFdTZeG3ZH8JofmeZotuixDC6wmP4FnPN7PBLv0pnCqx4g1TVV1mFEFe3iTf3zKuJM
	NNa7dcoQiyprP/YAouzFBm2Q+F3KspVqbtCioY2gHFe9w+6F18PHgtpoHY4uRMx8WkOYRI163fZ
	UknBMno8lGKJ/LsEBUBGLtiO+9miBb4QsHIaBDOwAC9RYqxJNxAEsxDVHMnIQVaaUTgm3aF+kFY
	ddAXNY5IO58Fbf8MhqxfoOcssJfa1QdCkIMWuxDYvJEoi7PzGUa0rDKqYa8/6l40fXUYoFAeQ/v
	GdoEBk7L0YWQSYJ7+5DSwO0yGewdmekTURW5SgB0LTqrO5oCoeZd/bn+bqzTm2apmOgHWl8l6JJ
	fGIZ0Y7Br3gN7P1BXav3T9ISTnY7CwaPKqptcR4SzDnDZlOXfICAgvLG06PeZvO00w6swW1+m1t
	vyKRhhmS3KMMJTankAmxR7OvLPho33GUBbGG8tCGeBApJxzG1/iEP4kb8MLLFoOwKC5VzG3F4Eh
	94Y4AM3t8KVfGouPv0hbLL6Sw3YxDKFDEJFUjXEMIQMnWzDRsgyfXVdRguolImF4yp5X7m54BCT
	rDTQfCKdvSlcXDcJPPD1R1VU5K2OIr5PiunT78kxVbKwXOAlO2R9uuDdEXzROooJg1Dqh08/zAE
	NtirA2HwAuQbS75pSMmResiFMIjwIgQL+Ec1gIto=
X-Received: by 2002:a05:6512:1105:b0:5c3:9d54:65a9 with SMTP id 2adb3069b0e04-5c518815f76mr131746e87.13.1797069253446;
        Sat, 12 Dec 2026 01:54:13 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:54:13 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux@analog.com,
	linux-doc@vger.kernel.org,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	crofts@kernel.org
Subject: [PATCH v5 2/8] iio: core: add iio_access_debugfs_regmap_reg()
Date: Sat, 12 Dec 2026 11:54:02 +0200
Message-ID: <20261212095408.134360-3-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212095408.134360-1-zoone.rupert@gmail.com>
References: <20261212095408.134360-1-zoone.rupert@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More than 25 drivers implement .debugfs_reg_access() with only a
regmap_read() or regmap_write() on the regmap of the parent device.
Add a helper that looks that regmap up with dev_get_regmap(), so these
drivers can drop their own copy.

Without CONFIG_DEBUG_FS the helper is defined as NULL, like
adis_debugfs_reg_access(), so drivers can use it without ifdefs.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
v4:
- regmap lookup split from the declaration (Andy)
- kernel-doc of iio_get_debugfs_dentry() left alone, patch 1 moves it
- htmldocs: the helper is in driver-api/iio/core.html

v3:
- rename to iio_access_debugfs_regmap_reg() (Andy)
- kernel-doc of iio_get_debugfs_dentry() moves inside the #if, so the
  new prototype can share the block; kernel-doc output is unchanged (Andy)
- callback written as .debugfs_reg_access() (Andy)

v2:
- move the helper to industrialio-debugfs.c (Andy)
- NULL without CONFIG_DEBUG_FS, that file is not built then
- Nuno's tag kept, given "With Andy split"

Cc: crofts@kernel.org

 drivers/iio/industrialio-debugfs.c | 29 +++++++++++++++++++++++++++++
 include/linux/iio/iio.h            |  4 ++++
 2 files changed, 33 insertions(+)

diff --git a/drivers/iio/industrialio-debugfs.c b/drivers/iio/industrialio-debugfs.c
index b3de1025ee91..25e4e7545b6a 100644
--- a/drivers/iio/industrialio-debugfs.c
+++ b/drivers/iio/industrialio-debugfs.c
@@ -10,6 +10,7 @@
 #include <linux/export.h>
 #include <linux/fs.h>
 #include <linux/init.h>
+#include <linux/regmap.h>
 #include <linux/sprintf.h>
 #include <linux/sysfs.h>
 #include <linux/types.h>
@@ -51,6 +52,34 @@ void __exit iio_debugfs_remove(void)
 	debugfs_remove(iio_debugfs_dentry);
 }
 
+/**
+ * iio_access_debugfs_regmap_reg() - debugfs register access through regmap
+ * @indio_dev: IIO device
+ * @reg: register address
+ * @writeval: value to write when @readval is NULL
+ * @readval: where to store the value read, or NULL for a write
+ *
+ * For &iio_info.debugfs_reg_access when the parent device has one regmap.
+ *
+ * Returns: 0 on success, -ENODEV if the parent has no regmap, or the error
+ * from regmap.
+ */
+int iio_access_debugfs_regmap_reg(struct iio_dev *indio_dev, unsigned int reg,
+				  unsigned int writeval, unsigned int *readval)
+{
+	struct regmap *map;
+
+	map = dev_get_regmap(indio_dev->dev.parent, NULL);
+	if (!map)
+		return -ENODEV;
+
+	if (readval)
+		return regmap_read(map, reg, readval);
+
+	return regmap_write(map, reg, writeval);
+}
+EXPORT_SYMBOL_GPL(iio_access_debugfs_regmap_reg);
+
 static ssize_t iio_debugfs_read_reg(struct file *file, char __user *userbuf,
 			      size_t count, loff_t *ppos)
 {
diff --git a/include/linux/iio/iio.h b/include/linux/iio/iio.h
index 5104392cce38..d82db4c768bc 100644
--- a/include/linux/iio/iio.h
+++ b/include/linux/iio/iio.h
@@ -1002,11 +1002,15 @@ struct iio_trigger *__devm_iio_trigger_alloc(struct device *parent,
 					     const char *fmt, ...);
 #if defined(CONFIG_DEBUG_FS)
 struct dentry *iio_get_debugfs_dentry(struct iio_dev *indio_dev);
+int iio_access_debugfs_regmap_reg(struct iio_dev *indio_dev, unsigned int reg,
+				  unsigned int writeval, unsigned int *readval);
 #else
 static inline struct dentry *iio_get_debugfs_dentry(struct iio_dev *indio_dev)
 {
 	return NULL;
 }
+
+#define iio_access_debugfs_regmap_reg NULL
 #endif
 
 /**
-- 
2.43.0

