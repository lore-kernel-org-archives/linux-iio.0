Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401362;
	b=G0POqtsUKFSxBirlCQX9w2qINPXSHi6ht8i/EW1IHTbro4OwSmY6Ixd2je1xQon2BA0C
	 C2cmdb4iJPB2ig+sL3R67EMkMyo5ABc2z9+zroClaWrkp+RAYvHdrHTOYqlK+PLVUur59
	 ODHjLNqMXf/NPjt7VdUe/Cz3WBtWgxXQr4kRbQdgRAFPyNbUA53W8403jAJi36CJoPrqZ
	 rYpI6LDST7xiQdqjPJN7PZYe6PzIgfZ6wSdBpV+r13wGXhoxdKGubKIZ5JJns3GcL3vjR
	 wJxMBau+iju/FiphU322j0vh0jqwaH38j3sp1x5e8kHV4ja+kCiXIwf74NScxdjucBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AhETqAy2XUV624v2uYTcVSsHVdyYQ/4qrBgHkFl1HuY=;
	b=S2cNgTojXNxoOJo/cCrfgFwf/nGT1bVWK4bhYfVLrE1CjokevByS7/nKAPUhegaiLfGC
	 spHobKrtjVyp41vXgQxUhP2iODPQszHZPB3B4CrjSaxVEjQmHlUZGqowTLZNpRrZu6eK5
	 jG4Ki3mxlG2DVGLkAIZo5g4MebeoKVDhzbfD6KtAD+eRkXd/wFoSYoLwKtcim2dkw5p7g
	 mZDgNv3svJPeiJhfy5D6Qi1WjXHGbmPzE9p7xwZm/LtC2vYTNkcM0Kc4B7BaM/UrshE45
	 Zh86mWSR0re/0EYguBmkDUf5PH+1BsHXEwKa9meFMXD+518Y9GW4nu4v88cZgju9RLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfuD6iJb;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C26C606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C26C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfuD6iJb
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso1647187eec.0
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401361; x=1797006161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AhETqAy2XUV624v2uYTcVSsHVdyYQ/4qrBgHkFl1HuY=;
        b=WfuD6iJbQKv45cEKEmRWEeCqufAeJ+nsgXED8fNtsYXZeSYWjKnG3Pva7FwkCZq3Xw
         y44cRD7vkscLXvlpP4/J1yxlnmw2+9DWGMGyqtEc3Nexz7AqLzlSCM0rEUeUpIfIwJsF
         Sjeov7jL0ej3syTsn3FilTOTwN2oC7cpyzvIwyngTTGvYNe8fCnt+uooPdsLyvrh0YNr
         Ovtu7flGH+t9UIKKzpIjS8uyE3QoE//9N5PXGyIzNNlnyAESMDaLDUZ/KDC2cQcr4EkR
         LIFYElqO//+1Bxk0ZvDVdv1jVDngAEPUOvdFdwCR1gXoeh/pb7AyCIt+oNp6EfG+CVYQ
         zysg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401361; x=1797006161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AhETqAy2XUV624v2uYTcVSsHVdyYQ/4qrBgHkFl1HuY=;
        b=TzdytKxWLJ1SD+OAI6oXNnwZBE3ID+2uLT9VvHPT6el03qbefroWpdDmvSYsZ99ZH+
         fKK4yDL96AGowiLhGpnSnMuE+k9cAr8M5UDpwth3hweE8rWqgyG5Vbf6P3kdB5Su65b5
         UEfpY83Aof1JmmMJkWmYXcONfIqjS/QI2WrFrnhXbo36IdfdvhKUDm5ATVRjSsqJuwae
         VdnfhdCgrUvWmWB2hUs5H7R19g8eWf78h/QLUxb+bLeIv2f5batNYTK/cuWfZcO4F4OI
         KixNtGBbnAoPEdS9V3mLk/uvQlijasscnZKTut/IypFNgtmP9MMBnCnqhVcafOT7U9oW
         YOXg==
X-Forwarded-Encrypted: i=1; AL+hErFloqR1nnmVu8gwvgOdoiofMXGCpb2Iu15uW8blhAN2P4rh6CMMUa1UChdfAVwIT7GcEDHvZMfWhuw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaIJSQ0Y8Okk3eb1evwqdelPgW1IiTbps5EWJ0cBJuMO7QKnIa
	JJZhliV3OW9XjN8wZ9VyrrXmepou6QxVchf1byYIb2VfvNme9f6N7t+X
X-Gm-Gg: AZFdTZf+8hvBUNPZtiAnpzlLZ6Q+D8Fy3Iv2hpQ/QMQrF4F+BTokiCixbs5LBorX/Oq
	AaT2bgkUjtAp+UBtJmgfXxai2EP2XYoGWS6A/ZGSHs2YisVJ2HJiOipxKggyu/zr0RcNXTnW6e8
	35u/KIAf1cVVmINenX5cT7HfW14NWYYvCnfyN+EvqcSd2tRlEZgPLllqVgnw45Ujh4awhok4xgx
	lNQo3N7T894o2ta2fxR4PXABd+ZfS8sVxZ7gLsgs3T2JAQI3EqNxUJoaNMHfpaLlGwMBKZ1Vipw
	4Rak6n7oFUOv38JPXtWI+DAyuu9b9xNoWj0Du8PWIzuBiTBNMiDFy4dXYLVv6iiWTtYGk9wBY0X
	b9gwN9ch5InQ22J8O/c41BeDcshvwDLu3FLLFwtUuQtNQSxZqpb4mcQmUsktrHm2WU/0hWPuY5Y
	vLGC9EyoQWny2vUNoszLGLgSeGqVcCGkX2W50/+HHpNGuVmByMuru6ES3932+OSA3R+J9/ZHB81
	UktImfz+Tsd0ZOVXk/poXUP/J2diXe1AL/xgbS6tINhPFn64MzOc+VuVp5jvPaPIu1lhh48gkHh
	aoYcPU/7yfi2q622FJN+2BLo2gh40mHk3G3/dPKwNGTvSnXatunDpHvOJzjxv0qxqabPAev5CBd
	RGHsEpzQjO/cHY/7YoR3irdTmjav8TEy4UJHdygAiYY0tWOBT6xSoWTUxkv5xv5opaF1GBd1AMK
	QgQLLRUzgndeuHGSxuLptA1rx3v7F0CfIzW9BGdUDsHg==
X-Received: by 2002:a05:7300:f281:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38751fe26f1mr2092599eec.1.1796401361045;
        Fri, 04 Dec 2026 08:22:41 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm11834807eec.11.2026.12.04.08.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:22:40 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v4 2/6] iio: proximity: sx9324: fix proximity threshold writes
Date: Fri,  4 Dec 2026 21:52:15 +0530
Message-ID: <20261204162221.923093-3-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162221.923093-1-kapoorarnav43@gmail.com>
References: <20261204162221.923093-1-kapoorarnav43@gmail.com>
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

sx9324_read_thresh() reports a PROX_THRESH register value r as r for
r <= 1 and as r * r / 2 otherwise, and the division rounds down for
odd r. sx9324_write_thresh() inverts that with int_sqrt(2 * val), which
is one register value too low when 2 * val == r * r - 1, so writing
back the threshold read from an odd register value lowers it by one:
setting the threshold to the value it already has changes it, for 127
of the 256 register values (3, 5, 7, ...).

Use int_sqrt(2 * val + 1), which gives the largest register value whose
threshold does not exceed val: for r > 1, in integer arithmetic,
r * r / 2 <= val is the same as r * r <= 2 * val + 1. The result only
differs from int_sqrt(2 * val) on those edges. Checked for every val
from 0 to 65535.

Also reject negative values. They are converted to unsigned int, and
2 * val wraps at 32 bits on both 32-bit and 64-bit architectures, so
e.g. INT_MIN is written as 0 and values just above INT_MIN as small
thresholds instead of being rejected.

Fixes: 4c18a890dff8 ("iio:proximity:sx9324: Add SX9324 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9324.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/proximity/sx9324.c b/drivers/iio/proximity/sx9324.c
index 762c327063f9..3f2f15d237e9 100644
--- a/drivers/iio/proximity/sx9324.c
+++ b/drivers/iio/proximity/sx9324.c
@@ -622,16 +622,22 @@ static int sx9324_read_event_val(struct iio_dev *indio_dev,
 static int sx9324_write_thresh(struct sx_common_data *data,
 			       const struct iio_chan_spec *chan, int _val)
 {
-	unsigned int reg, val = _val;
+	unsigned int reg, val;
 
-	reg = SX9324_REG_PROX_CTRL6 + chan->channel / 2;
+	if (_val < 0)
+		return -EINVAL;
+
+	val = _val;
 
-	if (val >= 1)
-		val = int_sqrt(2 * val);
+	/* Inverse of read_thresh(), so that writing back a read value is a no-op */
+	if (val > 1)
+		val = int_sqrt(2 * val + 1);
 
 	if (val > 0xff)
 		return -EINVAL;
 
+	reg = SX9324_REG_PROX_CTRL6 + chan->channel / 2;
+
 	guard(mutex)(&data->mutex);
 
 	return regmap_write(data->regmap, reg, val);
-- 
2.53.0

