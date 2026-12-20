Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724864;
	b=DaxiiQ6aW5WfJQxEnPyI1DXf9ZICeOqIjikYxll2YOTz19XD9+0RdrnXXti2lRfrEPRr
	 EbOE/bJZ9I7R/aRMSosre9dvnDVR3zAc7iBnUKTwlHHq8IOm7FIu6087KQeO5Hjr5Kgdj
	 rFDBKAMad9suyyLWtLg+dSnu6ulWpGZxrfw1K34yILjLYQUU1h0hAgJt1cqugZMchQiew
	 RXckaGXAKwhLf/3FI0dVXKKrzwOA8UIgorZk7HLW7fIFS6aVGGguZO/3ioo5nhpFwU8ii
	 XxG7noT4QleXCpY91K5VIkavoWSKgoDPJKA+XIiiYvEqg3FnDaqAhzkBXdeQMJR+Phw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y1snbY/2RrFDqdmGJJMyKLInG3hPauv7kJhArOS9+3k=;
	b=OoS47h4dPyV03x3jI7icdO8INSZzMO/aELfOjmwZETF3hr6Of9eM4y3J9kqxwfZw3GLF
	 UYE8he4ejs0Le4EfuoHcm49torQjQr/I6EdtNM/6lVxZcHVlsyznMqGu9KfZDOfqY9pMD
	 UjG0nd5yOxSEtZRmqADg1tU9pxEC+k0qj7TujX33LKDp0ZDJ1VFCxkXqt4OxDWhaZ09u6
	 qnR9Zcap0p0BjgNBADfFsZvyjr++WyhjzHOPkzQ3IuNvQjP+uNpjW/MQAflCyS1iejGLT
	 2sFTWwfdBgRNrkxFr/rVZ7dE3ml5tsX/8kqAGSu1aJm5AZu3nG6+0pYMuJWnov+x6xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zo3jGops;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82B9606A332
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 00:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C82B9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zo3jGops
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c565c047fcso1870632e87.1
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 16:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724862; x=1798329662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y1snbY/2RrFDqdmGJJMyKLInG3hPauv7kJhArOS9+3k=;
        b=Zo3jGopsNI0EzxSUgo/IT3PqD3y7Y5G/uDu4wcobvsEIUUEzxafg7fRbedcPBPdaos
         IgxqvR4/D0ADmri7NdIAxFsKLU/dmonyva751eCkIlbmoPon7HWsm1bc/6ZQDFkHnS4T
         UMksXT4ikktz9Fw4P6lacVslzCW3zf/5xUWWROtg2TuFcVCSTAWXxZKEaz0BIyHzH7qe
         RL86XptY/TRZKbeS0xSh8Gb0NLmFmfixjO7j0TqC8ZwI05mLNmINin7j84HI8UMyccT6
         guZ6WktDbwj5ijyvho5wrW5ex5ZVb9y/dUSvBXTzOtOtyo6/C0IhLyxaJnwgnXB63CwG
         J9QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724862; x=1798329662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y1snbY/2RrFDqdmGJJMyKLInG3hPauv7kJhArOS9+3k=;
        b=l4Kpx6p9s9scFt58ttU68VgyzMA8mSK9eBsTOWAMvdVxueZGSjZ619PbbUX0Qa1o1R
         uiiCL29GWl6HB+NGuLPzSu3cme70fkKr/nOcI3VMwtmEyqfx0bvDVlR8gMBuIY27kw23
         G99RQv9ILc/LQaIQpFA6M5YDDIYccK/QAONIP7OxU34flUYwnUNdUICzbja9ZNhG4wjH
         oo64MYMm2Z37Kv58euMEJjYyXkemchZBaiIw65qktmvRtmkBqiwn3++w8MWgK2fIvYIG
         Fw9GvN4vzG12lWs3i1jW/lR9kD8+ujTSI1zp5TnSEIIh6qLjG/FRrhUVmag2Uv8XzPHE
         XuGg==
X-Forwarded-Encrypted: i=1; AL+hErEqW7UsCuxC0op/rnDTvvLor/e7aaislhMEvNJiuMhuPX+tjlg/PJbbdC/Xd+Mawblty3Slmmr3JBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYsUym/oiwxcCdl1UvGR1T7xrhw+Tjwc4uGVs4K2XFumM/4TA9
	ccWBaRwCMcJMPVZ9HBufCyAev/fYWeiHj7DY7RALy6dxpPdfq0d7giZ8
X-Gm-Gg: AZFdTZeGC+06AZimypbeLpGK2aAtaYK8RQ9sX8Eo2V0/cHyXnbo43C9is/NfNRCirfU
	6qqxKCwBWe3xcUPABf3APFI2lRaUBAnKKtt+vkvgZnvmZl5bxyVpAEmaSTjVmJKaKls0HyUksSu
	8aYgSebNasMvd+zDMNxzUxSOkiMs7mEsVdlG6Wm4KEGv7+keBZo26+VTcICXWqPpct1qQEPSSo3
	z6/bKUH7a6m4Eip8uD7BkZG5/CKmImoZUK1bknmlNcGFcIOa5Ny/yfHf8Yxdwq0T8t7lxhncyBn
	jkst8ehG0Bt04vF4hfvY50H7echJgithqPHtpTLcevHiyosZN6BwuqQcfnrDohEVLnwjCdsUJcU
	Jg7xIC1sh0SD3mkcHtAQ3Se9fP/A6NkNysEpKWSgOsQIdhkuxI2h/uhpfrvun2XbEwy0kzsti9q
	2biMEYDfJvuLxOjCDGYKzGLGZtqT3OMgpM88Ek7f1vF8hJQwnVyp+vHAoz+up1o4nnE0XlItm1e
	7EWViGXQLKiW2DEakUvK7y3rvx4VZPPkyw3lG6KXhwoQzMNLpfevNKqzLWG8BwcMAQdxojMhMXK
	N3qKHXC2AYSMEd2jB+3teSY1GwEydzojXL34ZIKdmu5fR0kIaGa9r/txIJJj5mRNiE4i1yOkI84
	2D5oLjNNrzcStDd63YB4mdZ1sI4yuMBfS+JRX+gax
X-Received: by 2002:a05:6512:1384:b0:5c5:696b:7351 with SMTP id 2adb3069b0e04-5c580a6b8bfmr563565e87.51.1797724861784;
        Sat, 19 Dec 2026 16:01:01 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.00.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:01:00 -0800 (PST)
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
Subject: [PATCH v6 1/8] iio: core: move iio_get_debugfs_dentry() kernel-doc to the C file
Date: Sun, 20 Dec 2026 02:00:48 +0200
Message-ID: <20261220000055.301209-2-zoone.rupert@gmail.com>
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
v6:
- Return wording "or an error pointer if it could not be created" (Andy)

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
index a8a3c7a3e85d..a7dc0a0d0143 100644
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
+ * error pointer if it could not be created.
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

