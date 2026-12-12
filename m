Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069255;
	b=DhVfNmerxADhfjVnTbwgqN1NknJh4oI1S7s1U/cclb80Zw69/hCfltpqdONdKV69zgoC
	 2z29LUlpYgEesV9MQ89cAgn/o/pIf/+EJ/oqLr0io8jeKMkGPN/Mkp5Meb8IjpBKotMPU
	 8lYlQfPnPMUIPxgEhSS9yWiYy3jhqKim93JyKY2uf6VXCsC+gSrO9Ho8xkN0hsYBLUouB
	 LoIkkvpfvUrwT0U4nYYwlSEmshxv9g2lj6GKce0YDjGwjhi3CCSYO0MQm0W0Mb4KMYnB9
	 8RWZTolSR+DoG4RmmWtW0Kn0AyIXrAsRUMAkFRtj9FyjoN5LZ7mYDv6SPOELoN8NE8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0/UIrMXPTUO2Ww2v/6YcO4NvWeO+HYfpkeQPy9fXN9k=;
	b=FwB4aqnT6LiMXkZHnhlPwMu7sYRzwbVVbm02Ry+TCjUNis1gFkwN9QVtSnhoHxEZuiha
	 GFY/zo8NAT987i6wiZWgXV6Qml2PleKiSIjfhQm2WqFpbJyu6FljCPV+hVxNTpVR1fMJM
	 4vs365mDLCLAe0onTn/XXlX4+mYD/64kK52F5foWAup70nIzuosTNM3hSlri+fy8AXM4Q
	 d4uHgj4NyRj2YjpWKl4Jq4d6MzFRtlfLSROc9bja330VojcSsbA13vR9EWROnkKKhI8kq
	 22l07UatUxx/3PhxohT3XNM58+uiFakc2EuTDhvdC3DiqxvXczpF4zr0gxuojF/KzdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjCazis8;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D644606A32E
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 09:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D644606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjCazis8
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso1272622e87.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 01:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069253; x=1797674053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/UIrMXPTUO2Ww2v/6YcO4NvWeO+HYfpkeQPy9fXN9k=;
        b=cjCazis8cox7TgC5k3Nt1YW8VmG7DhCfBsoGYfjg0olWmvZpej5MvnXViuZTxRc36I
         9nlYaVsnLvKamzNoiWVplaOKZaqraAtfyky1o514MaDRDWtx8gMXkK8iuzBqGLZXlVgt
         W+Wzt7GSnH1MwYB+gwDdv2zVuIN4KnXksHjrAXHPMZH/BJnh3xekfyKkdtiDXiS3T3g1
         K+abB+ivDiisOcXUPtnt36MdciDrcPX1+TNe9L4UyDpMj6kbOot1LvmKae+TMdXAHFJB
         MfuG4JXw8ErfEodoRBiCTOaJbQJDH+E+3h1G4EdKG6iSHrwRT3/dzAtoU9eTtcugSZS2
         M1GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069253; x=1797674053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0/UIrMXPTUO2Ww2v/6YcO4NvWeO+HYfpkeQPy9fXN9k=;
        b=o/IVtdgmypScmD+Sw26OyMu870wKhhLGJ1KH1mOK5lwsDV826I2bYhtaTovf8QyybI
         b1OKZFbhtgmNeJEMA6RsIHoOd4eDYPLQoSf2LdceZ7yKqu6oWokxKdEjNiu09+ymFE0m
         ttvvZAcXWd0MN8mPN5gyCd57qJHHnVV/bTOqdzA9E0dO4HMp52iFe9fRg67RT8xb0PHO
         kTmzhZX46B4XeWtctMJRwlQFd6pW1FI60io8vkogR0iwp9Eq6EjnRO77jUcpvxhmAS6X
         gFXcZvWIi/49a896yyBvIFlggaoa69Hn16F+LKK9wa+bxUdMBN8bfH95m0WcGuZ/3QKH
         xUYg==
X-Forwarded-Encrypted: i=1; AL+hErECXiDNqz18RpmhzaZkZLxIRSzFrMcxkRlVndqGCxwD5gu0bL+xk97BKwJvbHxe4Y62hQgTt/L8zQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfOEKhWg82O3YVogmzmT1jl5wz03bkXVj3dsDlxrsE5cYK1Xsw
	jHrpZpBzUQSxvxKlkg4jtU0ebeTNBUSDsKZ0OeDfB3Qw0lcV+clBfwKx
X-Gm-Gg: AZFdTZe+4ZSeMd/Og2AycW2+TEn5X6bwtxAghyxt8QKinLQLspnb1NGCO/eA1Og7jFQ
	EGrAKWYGOdCa+QkiHNVg18ljYRBpXFNCQWLugSw7K8DqJq7KEyOcvLWOoPsz8CfMGKS5xCfx3n6
	d2toM+VmCDFlUI3KlaHjXQ8/2iU+9fLkn6lthY5CAiz//LYc7oYMEpI5PrG3SXkdNvrZZcOCl8L
	ARqXt2xArYto4BFU2lWKOK4KAr8p+z/RloQdnVh1bbcahzLn04OVKmOhKUj6PkzKpts55IVO8vn
	rhoVP/mHb1g9ewbM+wGIJpSRZxeQxs7LAL5oTrozEXucfZiozIyfim4wA+NbzM3Ee3fF3n678LZ
	FL6O+44iKB3D12NvU1zd5jzeiAATCMtaEO3RW1cI5bMh96J9KTkXcuCU44pAXeosRnMYSqqUQHj
	TS2KceozdtEBeGDaIGNEMBKrirGG3CbJLOTTr31+9lCBmpvq9D6njVuUgfsZQvf7AQldtTDxCtr
	a3713XAMfk+WEr1+tjyvLlCNmQ52GXeqNovsbVMiiWFUuLPyxgzygCTDOQDoFsxuYZUSM20r0s9
	jKIEFh3w0mzjNnaIfknAiuGJ/gGeb+0xhpqGpIF2o96TOR/9iKgCjULJbTBKcwHCXGn/wnzK2Rh
	KziTJ5IwCGLnwFFCY+YLvymEpdA12GtncBZFEx8PlXoGQQHa27ogGY5XDCLmO
X-Received: by 2002:ac2:4e06:0:b0:5c3:3b2f:dc6c with SMTP id 2adb3069b0e04-5c515f51863mr290321e87.16.1797069252549;
        Sat, 12 Dec 2026 01:54:12 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:54:12 -0800 (PST)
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
Subject: [PATCH v5 1/8] iio: core: move iio_get_debugfs_dentry() kernel-doc to the C file
Date: Sat, 12 Dec 2026 11:54:01 +0200
Message-ID: <20261212095408.134360-2-zoone.rupert@gmail.com>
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
Content-Transfer-Encoding: 8bit

The kernel-doc of iio_get_debugfs_dentry() is in iio.h, above the
CONFIG_DEBUG_FS ifdef. Move it next to the function in
industrialio-debugfs.c and add the Return section it was missing.

That file is not in the generated documentation, so add it to core.rst
to keep the function there.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
v5:
- add the Return section (Andy, Jonathan)

htmldocs: the function is in driver-api/iio/core.html before and after,
now with the Return section. The page does not depend on
CONFIG_DEBUG_FS.

Cc: crofts@kernel.org

 Documentation/driver-api/iio/core.rst | 2 ++
 drivers/iio/industrialio-debugfs.c    | 8 ++++++++
 include/linux/iio/iio.h               | 4 ----
 3 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/Documentation/driver-api/iio/core.rst b/Documentation/driver-api/iio/core.rst
index 42b580fb2989..02229605531f 100644
--- a/Documentation/driver-api/iio/core.rst
+++ b/Documentation/driver-api/iio/core.rst
@@ -180,3 +180,5 @@ More details
 .. kernel-doc:: include/linux/iio/iio.h
 .. kernel-doc:: drivers/iio/industrialio-core.c
    :export:
+.. kernel-doc:: drivers/iio/industrialio-debugfs.c
+   :export:
diff --git a/drivers/iio/industrialio-debugfs.c b/drivers/iio/industrialio-debugfs.c
index a8a3c7a3e85d..b3de1025ee91 100644
--- a/drivers/iio/industrialio-debugfs.c
+++ b/drivers/iio/industrialio-debugfs.c
@@ -25,6 +25,14 @@ static struct dentry *iio_debugfs_dentry;
  * There's also a CONFIG_DEBUG_FS guard in include/linux/iio/iio.h for
  * iio_get_debugfs_dentry() to make it inline if CONFIG_DEBUG_FS is undefined
  */
+
+/**
+ * iio_get_debugfs_dentry() - helper function to get the debugfs_dentry
+ * @indio_dev:		IIO device structure for device
+ *
+ * Returns: The debugfs directory of the device, NULL if it has none, or an
+ * error pointer if debugfs is not available.
+ */
 struct dentry *iio_get_debugfs_dentry(struct iio_dev *indio_dev)
 {
 	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(indio_dev);
diff --git a/include/linux/iio/iio.h b/include/linux/iio/iio.h
index 8b3fd7673293..5104392cce38 100644
--- a/include/linux/iio/iio.h
+++ b/include/linux/iio/iio.h
@@ -1000,10 +1000,6 @@ __printf(3, 4)
 struct iio_trigger *__devm_iio_trigger_alloc(struct device *parent,
 					     struct module *this_mod,
 					     const char *fmt, ...);
-/**
- * iio_get_debugfs_dentry() - helper function to get the debugfs_dentry
- * @indio_dev:		IIO device structure for device
- **/
 #if defined(CONFIG_DEBUG_FS)
 struct dentry *iio_get_debugfs_dentry(struct iio_dev *indio_dev);
 #else
-- 
2.43.0

