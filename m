Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551416;
	b=R+A8RAT/cLUJH2AoaNuKLhIukDm1U/qUkE+pxbcvpkWR1rNAJtnEeMxsVSDLU591yzCE
	 rcemlluVA0bDqj/g5C6UZbVlPRsgPZsFnFaiTp5pIw+RY7J85eyGLmjTeNAggbmhcxfao
	 u8X8ULLvymma1pIeuQeo1y3OTqZJrScAvtyxKBN9VzfvHF9fd1iT1HCUAUyKWFsBuIYJw
	 LCChn50hhGQkl7fW07Oy6JGz73KuOWVqOEpaxQ+Wt0iFrT31x1mTk3UOmrZoZJpclMqQl
	 IJtd6lQ0Oc5UScjFMUpP9a/y6Sp1vNBCTnCFeeNQbyr4qU9wkwoh92cUIlyFRXFsH7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aEnerKZoB4+rttsiEXpW6GUP/g8RiBEx76n26IS5rS4=;
	b=2g6p/UTLcZjFQno3CCi4MsidT16nOlYF4lqirq/Yk2o5r6eUWr99+i5EbFYsnS7GNZTX
	 g5d4687FOmgYpfcLzOhfItTfdP5Ccfkh7EV6e6s69OuyGBc7jgH/UHfTBZn4/zDj+sT85
	 7mxY4vGI6kIS/Z9cb9VrZ3bxhaN5A6vqtXCYjtr8pLIoSwvLWXKzs7LkJINTqjn6I3FHO
	 7d2RyRor/TuBMBh7486dC/hzFmo3BxQboKEjEUwC0r++af6kZxKE00VzR7M6CHZfUMNzK
	 wGqd83T0Bu+ZBfAncBcTpjmC6o1GYt2LrgSjISz2gKAtIgsQAVk81idfAPcOlKcWt1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1u5N2m7;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7397606A321
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 10:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7397606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1u5N2m7
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b00804c30aso16392871fa.1
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 02:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551414; x=1797156214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aEnerKZoB4+rttsiEXpW6GUP/g8RiBEx76n26IS5rS4=;
        b=g1u5N2m7cANYbRugFpZmf3wje0ZqZm6RRKef82zv//xyxOVYuJWrbnBaCvX100/WV6
         k0GpBu0AREKu8Jrl79+Q/C+VpYzD19a5sOY/D3pJ/5xzAlMVnuY8uFvjS3A7uzb1zEp8
         mTb+SsEFZRr4LWd6nSa5fXuzNm0uxXxoafPggTwNfci4bDJFBltqUs3poIz454dtSuiI
         gAppthAawLS2b9Bw0bnvHRIpcN0svDrVZez1bXyS/vdB7kbYZmniD67ccdgN0dxjqMfP
         5gIpzlTfZMdVdZ6VUfhakpNo3xIVVWtWeZHshUHyc5msqSVBO/n8NMGUnHdsS2aEkAjT
         dLgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551414; x=1797156214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aEnerKZoB4+rttsiEXpW6GUP/g8RiBEx76n26IS5rS4=;
        b=CJYfIWDhGqiZbLNdgaasG0gOcJtLxF5UQKuqY5ZApNiHv8UZKUIQGRw68M0hi4XqwP
         RWSBny7sBNHNGdNl3xua1zRvXNmCWCweNBFvVRDzGQO0FjX9b43uAxKYtl/UHj86La7e
         fgSkIDRHyCB/Ru+TEg4+TtN1wQkqSw4uNdOeyFoZ/Rp5/5xL8XlSi3o7/4wEpQqb+lUB
         8SkoMGTN9DbzqFxpK7FTCvsNl39cmw1c1ct7VVqrTGBzw55rUtwIEwBeXbx4dxIaLtWv
         JTfKwlzxPrMoQrqctnk2JmhIrci5/a/O/z1c7n3Lf3fqq+yl1sAZqVsHGQ4CnYffHToY
         Z75Q==
X-Forwarded-Encrypted: i=1; AL+hErFJiLhJPSldesGj2VBsDve+pcIXvmiNOU1d0Qtv2U5LVAVl9dhN8cpHK19nJFGcaKQXvu5TXCkSjtw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5uNeDhtZ9AXOgmlgPZBadT1mWFacA/Mi90YdtechFOKWIE4Tw
	NbmtcxZyf58ks8clUbR7u8ocCDpzK3rC5ZLZWz5dAh/6Vl0Rd3gxRZkj
X-Gm-Gg: AZFdTZcm9klG/hpQXu821YIIL00lABjBv+41AF0eWySAJq6fuV+Wxu0LoWFwqPazF1y
	BGoj2/x7fqxMnZ8WcTIvMwXohf8R+wjcpa5HtU3DBIa8Cp9uym8R2Srbhyn/YNIOLVqwAnb7OS5
	gNWA5DbUbdsZJ6TEgiZXgV1PLQLWBq2KX1VUTx+Ks/TT++5ykQJv9sBRwaIX2zwKuZva9Dw0C8P
	l1NzNIGLlHu91vh+WV2gdTOlYnv4o2Rn57YDOaccMpwybL/Xkql/qlSS+xfMRS10nIhJmoSfYVg
	PC7wpw9m8oSd0Zph+OS6FvLMJHRLTtEWws75B+jVhyDJ1P99XZwHeIliSSDuI4/wWkmRwkmwrK6
	v7NSQmI/3TqWQxKm8s1fmVtmyb25saoT+XcqLvTlkGXPJhdWReBZYFsK1eXc/UJ4YKb0JJn8bfD
	R/vsifPpiSeuS+pQxsGb+7rU3r1SGGEsZkGJb5Lm795wHPQawvpExygFJpsPb5pdZ0qjt9nwQjg
	Gwhu6m/vq5YDNGRYOWBCj/3+in7pOUi3y90BkntCznCdFuui+WPAox+310aWlPKT2tjmNFpvZfN
	mmhdkQu/UpiY61+lj7N+ls4nRyxdfx4YPAYP97rjLBspb24mg+CmtvHKw7w09Rlu7I/p5x920UY
	XFtL+JfHz43eVOlIUew==
X-Received: by 2002:a05:6512:3e1c:b0:5c1:4ede:6fcb with SMTP id 2adb3069b0e04-5c38616b8damr1537642e87.8.1796551413880;
        Sun, 06 Dec 2026 02:03:33 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a69fbsm2223243e87.10.2026.12.06.02.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:03:32 -0800 (PST)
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
Subject: [PATCH v4 1/7] iio: core: move iio_get_debugfs_dentry() kernel-doc to the C file
Date: Sun,  6 Dec 2026 12:03:20 +0200
Message-ID: <20261206100326.45569-2-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206100326.45569-1-zoone.rupert@gmail.com>
References: <20261206100326.45569-1-zoone.rupert@gmail.com>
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
industrialio-debugfs.c.

That file is not in the generated documentation, so add it to core.rst
to keep the function there.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
htmldocs: the function is in driver-api/iio/core.html before and after,
with the same text. The page does not depend on CONFIG_DEBUG_FS.

Cc: crofts@kernel.org

 Documentation/driver-api/iio/core.rst | 2 ++
 drivers/iio/industrialio-debugfs.c    | 5 +++++
 include/linux/iio/iio.h               | 4 ----
 3 files changed, 7 insertions(+), 4 deletions(-)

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
index a8a3c7a3e85d..a331a7c6f8da 100644
--- a/drivers/iio/industrialio-debugfs.c
+++ b/drivers/iio/industrialio-debugfs.c
@@ -25,6 +25,11 @@ static struct dentry *iio_debugfs_dentry;
  * There's also a CONFIG_DEBUG_FS guard in include/linux/iio/iio.h for
  * iio_get_debugfs_dentry() to make it inline if CONFIG_DEBUG_FS is undefined
  */
+
+/**
+ * iio_get_debugfs_dentry() - helper function to get the debugfs_dentry
+ * @indio_dev:		IIO device structure for device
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

