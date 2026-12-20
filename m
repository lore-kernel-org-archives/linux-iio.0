Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724867;
	b=kLwl4fRBWC27lZpcb646yWYZ/zYC5HYGUQHILrGj9aCWeotwvrrjpruT8NJDWy/pjd/s
	 4bNyzqp/REKe0dZ3SQM4zyAZayucMRNHhtRvs5r36qoKD+NPgXr+bNNl4afaXEZvwqbSV
	 6IIUaSNTHr7rqXyAUxanH91i8H0PAkMyZBfd0uYdQlX15g9/TLhBHpxxxS156NimK98w0
	 LH6u4JmMV3NrnauNfqodd5WChlpWmy5tBM9XPbydJxYqu5V7VmvzomlnpEqCku3LbpmvQ
	 70w+VmCZmfWTNpOxKfowm5omhg9l9k4VAKTJsi4KxYbBh5oCqAApN35l2f3STHBjgjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=l5RisTB4OlJGXy+nEGCT1+Kf6rdoUbGl/5uO9KPzpPU=;
	b=rt4oJDVg70hhQWvF8ovnxPuLes0WFd7YznSfomCQAZq4tiXaISL7EkQS2UEJ3CEb4+j9
	 bzRivsxhMbINopgdMMQQ5k233Mg5rGEzGRxT5q8CP2wfppIoMNdy3LR1xt7C72TJ3AWUb
	 pvLFCzMRM06FLbbzk+BxGeJY5h+omeX6Dul9n2RBNnuXBbeF2h0wHasF+JLTAfRU+BGq1
	 eNIUvURCsS3IfrNCOsvj+0MzdgFPvf3/MvK0oLzem9rFtRGPZssxg7oiFdtoD7DM3VX7Q
	 g5pBVRmsMsOJA3Pf2/NG9HftNRo5KEtKljbLgHVKpG7ManA0SYvi3o6LuHEZiUphZjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPbXvUL9;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6779A606A332
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 00:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6779A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPbXvUL9
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3bebd7dbce1so3602001fa.3
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 16:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724864; x=1798329664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l5RisTB4OlJGXy+nEGCT1+Kf6rdoUbGl/5uO9KPzpPU=;
        b=oPbXvUL9Rua1gzqD8Mk4rzUkciE2MAgrvdYlCBnr0xQDbwZicX97038HB4SvcwDERq
         Zpcu1f192HuYOVC5oG1QYDg+3jSjYc6r18ZF19Niuqt8ha6bTUpEt9Mf/DAmQf9ngetK
         JuEytz/cKPXYZBUSBWvnn7VQL8cFJl35EmqHZJnRugNqjimcTSCLN5POSDs0MA5vgJlQ
         RZBdhrPEq8UhbMbTHZW2lAgMEZtKtzXfsLcvbxlDmlO29xCHEcRmOXFyaBWtIN1huvgd
         JIHHq5VUIEfdsVSn/W2oedoPPECagWJ6WD6KNJq/kIqm1nzE5whGzK/NKGqbdIGdlzMw
         M76w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724864; x=1798329664;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l5RisTB4OlJGXy+nEGCT1+Kf6rdoUbGl/5uO9KPzpPU=;
        b=H0iN5OGFSHIxC+TF0AmjNT0GXlxEr/HjP+EzdcICZxnPEgZ7uTUMtNsyeo4xAeIMHC
         +XKPVIWYRLxlM+GuBP0tqHHB7WduTtT7tdx4ssbxmhrlreTDHKFRxGfD9Ysbwy7SgPVE
         Xm49JvsG3UUv7efrBNjlYHvs0WgcDRXUasy1m2jHLlrME98pO2aqetcew9Uyd5GDgjdn
         XbycML7BLgp/+U68V6br+FWOdpVE39jmlG0eLcH5jblnPBX3h9pN2G94JyxtaMUn33K2
         S9eAn/+/HtEiMBdGga5Sm2Is12z3s8KsBjLNSgKFT+e//BRgYGaXQEcJT3nt1Sm4vMIA
         Fn9g==
X-Forwarded-Encrypted: i=1; AL+hErE4h3cfZORBU1UCbaFNGaGPllxmdYOze/a7DLwFwOygESEV82iyPpcytOZTPsr+yO9nnDa9ev9TEu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF//E/6ObDDPvUxEXDJA3FyB8DglR3fetU9s03cfnEIGrpu+bRF
	tUx1njNBEeodwWWOegws3jX7X9g0t8pORgbPKn/lidUfRJfjhOY8xPJptN8dRB44
X-Gm-Gg: AZFdTZd9PG6iIKJL6vHL8f8A+nUNKANmL4Q14krbr1du+Prn0UHm54Bo3tO7i/y07R+
	FyVbvlQhfn4xEC3JDjN4mIAo9q5ERxtI6uB5xaB8CIrMrhmJmD5gl9qsvLz4yW9tngvR5TZRRwl
	gNH7Gn89dHyLQ1HIb5sL46QjpaGh/rQg+d1ABz5ADbkRaWBAvleVAeTQhA+uE5xOphHcloTzpLB
	yYmcxfruyE2vb8J6g78pmr6uijrG6PxkZkY1om3BmdwO/IonXu0hAfwF9Uv05etbZr7qapyOWcE
	IxBzitZUVS7ynDpyK3FyRWHiAdHppoyq9MH8k0RCxa2xjYyI0hS9RWFNiB7GiJVFQJwEfB9r05B
	g+5W6I8PCuMAQubzy7POkDZNcG2Izd+/oXTIgWX+qmYdI/8pRpuz4rMIIfQem2eSKOzrJdT1066
	kY57weH3Atw1FnX1Tu4bVVmoo90dRkD/4uCkvlchEd/7riHfzLBvgLfXX2CSAEJdkgRSedeCFmI
	JhgI7/YHfbVoSm4m0/N5ve77xy9av8/Cq+2alN8VFU8oArlP8fOQb/y/dPLwJGm7x7Pet3UAIrr
	RnFjb3dgdkkHRdokshsvlbIEbt5h6nyl/RgVo62emtHZQkZTlyZb/k36GvlpSn7fqUeIzRLYk7h
	AXzR1IhpG45gm0/X3wnVwEGJtTClLi117hpmKUmE=
X-Received: by 2002:a05:6512:3a8e:b0:5c3:bbf6:48a9 with SMTP id 2adb3069b0e04-5c580a6d4admr853635e87.61.1797724864371;
        Sat, 19 Dec 2026 16:01:04 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:01:03 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Joel Stanley <joel@jms.id.au>,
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
Subject: [PATCH v6 2/8] iio: core: add iio_access_debugfs_regmap_reg()
Date: Sun, 20 Dec 2026 02:00:49 +0200
Message-ID: <20261220000055.301209-3-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220000055.301209-1-zoone.rupert@gmail.com>
References: <20261220000055.301209-1-zoone.rupert@gmail.com>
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
index a7dc0a0d0143..7ac46824a9ad 100644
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

