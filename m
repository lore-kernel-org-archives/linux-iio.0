Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374493;
	b=YEQil8PosG5VbZM3LRI57L2JUKmt7m7/BOGUQOFrFX8kfX6SnyD6tp1lpk7Zipg6SCvA
	 E7tjMwgjYdtGxdC6Cv/qEDqeY6htW/8aIYOWT062c6i9Oz+xJiSkBtVf4Gto8JZVwpPco
	 CCtZAVlTwhW8OdEHyv3eFeS/C9OiP278wN3e+p71qCJnN8A2/20exquufhaSsFa06P3xp
	 kKZ10pfSGUj3x85FtLyU7bYt3vRsNPXH+9mbgVdRkdYuBpLsMvfO6l0l9Epo30s5iMBHJ
	 PKu8T8X5H1AQJuBH21SEhpH9Og8j1juzN8f56FraMHztuHz7oXVK/ujE2KmUKLNjDYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Tw3U2CpSOGy0Jac+VKSOYCigVS+els1WIXrSksOL3bg=;
	b=b5RfJeROisxIpVcmJrezRavsMUqkkSoat9X4XgqT3wHxIWPG7xIKvY/icMQCkaI64FB8
	 b4D9nVc4rLsQjoe7O+uwH8BjnFhXqggNUUcY4Xpz50KcrV8q1CUewAoOFpCF5Es2xYLSJ
	 W88efTyJZeLLImeoeg9TxWFfDxiw7vkC6jj12WyJXaDLjbT168OiKcBTWM3exqan62dfR
	 1tn76tIx8E29oKw/stkVJ4G9+/kDVE7pgWI+PrJyqq/3xxvls0M559Ovgo+L4/NqGHdyT
	 odvDuP7vwxsIfTEWWdHeVgBtehrV6wF5kBEjppocwQJEcGoxCOLeFITwEgcNyRasvGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yEy3huP1;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF014606A31A
	for <linux-iio@vger.kernel.org>; Sun, 27 Dec 2026 12:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF014606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yEy3huP1
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38abd922fc3so6985449eec.0
        for <linux-iio@vger.kernel.org>; Sun, 27 Dec 2026 04:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374492; x=1798979292; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Tw3U2CpSOGy0Jac+VKSOYCigVS+els1WIXrSksOL3bg=;
        b=yEy3huP1sSZRxLCMeMuHn5L5SZ9jf/0LCp9RaH5Rw8LPzp63F/u0J34GicXfrTHuNx
         fW5v6sKHhu1upyCf2tNHnXVGs9fNBRrOIdpcZ8Lw1Y1+1HDQJf0QA7sARNduNflQSMTt
         Rxl7FHfc/nzZFPw6A9q9kEp3gx35UcQkCyDh95PpypswCDBe70IQA3KFW/d/Dk0+L/QW
         ZEoF8sV02y2Qid7jVVCtfOrRLk0rR+ExwLNKetwFbJagsYa6zcleKghooav/klSEMCNo
         o/kQ3k9aiwtglL5h6IyG1i1ANz84Vcl8HOj73LtmHYspZ3Iwei6QqMhtYoiJPckIuofc
         TaBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374492; x=1798979292;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Tw3U2CpSOGy0Jac+VKSOYCigVS+els1WIXrSksOL3bg=;
        b=0woMtE0IyIIC5u6Tz3eWpw58CBWlYCWB93tGg5fy1vXZK1y7C4SDZDYgmzKl+aK1nE
         hEFuul4ywvmHdi51EWUDE4RnD/M+vVxV2Q6JmougAzUtX5QEAjO7eYDzte8H8ENCIqWe
         z1uGd+RdVIlNxo0gZMXFTZLXS71sL/iaTbFamQfFnBW/YQo6YKMMOc3/vsbJksC0og7/
         /waMlr7MYE+vDFKAOSZm1xUd3JoGT6VO1dQodwK4AGp0pvhawk6MxHHiSsvCRKLrqY6/
         JS2KXY5M7uVhRtVnsNtwrYCoW4clXPrUUqpF92DJYBLteYJVgUto6sRpTnn10vwW/vTP
         YzJw==
X-Forwarded-Encrypted: i=1; AL+hErG/5sdm8bQTmY1UrKIP/1GupkFVDzh+7vlxJCUuE9K/CscuQ0i/EN+Y5WBDpIT7yAzKn8201OBMwXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+5QRV4zE2ubXsr8wF0cB0p541gK79EcUi9bWx01V5rnNkb+8h
	Ljvyu1B6l/UwNjHEwZoGEdZUPmCEYAbnZCZhnOrez6qXawI57LvE6kdDVEpCMH7d
X-Gm-Gg: AZFdTZd6LRbyuRZU5OQmpuzuuU1aynjt525v+qLSemBr8MLNQEsgjZ2LLM40eaggJ2/
	e2wVAucXPqaTjp0OFE1VwP01eHX8fM+YmSMDS9b29ly9WThuCX+fQ9njmDA+fby6msdv/ilejUO
	NboRr58ojUXZKV32Gx7XZtaREBbUiTALsGRhtHSG+V8CFvDy3p8viiMMrnQV1kuCYwUCKdvoTZK
	gAjfDbrT9eobo/YyV1/GcLy63C00pPF+9azjRDOpd/i9rx5Qj37YjvRz1cW9132dApsACmhCTef
	Usbx+ZpDAvi1a2QL0mFo3AU2Kh9azd1q8uPS+6RObQNMuQtwpto05+ZbNuoQW4rWa3bm/8YFn9D
	fb9NIO5gIfg4xrKI5X1UniB9YrwQySBPbpOxrWrEpXSHURsxj1eA2Cq2apmMDX2c2fPSpkCgBp6
	QziGQTCvqGfi4Vzq7NMTBeY8VgQutvHCOjyVgnIANlL1fKqyP7rhD5652IRASnQIMXiRqF3ZzeF
	7h1BO4xSlPGeHnDj0d9QLbM/JI0ySQ1+eLSC4rxSmp68qcP1eXV13PCSsDUTMy3lsR7g0k3XmpH
	GqfBHNOMYyM1NBMFf2nZq8F5YE9S8/McoBFuxo2wJlDCnQIq4Jw4XsHT+h986WtpeWbm
X-Received: by 2002:a05:7300:7312:b0:38a:bdf8:e70b with SMTP id 5a478bee46e88-38b278c53e8mr22411548eec.24.1798374491756;
        Sun, 27 Dec 2026 04:28:11 -0800 (PST)
Received: from [10.16.197.164] ([2401:4900:4e27:4985:415e:9669:1871:a3be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm32974695eec.11.2026.12.27.04.28.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:28:11 -0800 (PST)
From: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Date: Sun, 27 Dec 2026 17:57:35 +0530
Subject: [PATCH] iio: light: vl6180: Add check for sampling frequency input
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-vl6180-samp-freq-v1-1-9c5b7e9ca946@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CQAxA4auQrm1CGzNOuAphMTBFa+THqRITw
 t0ZcPkt3lvBJKkYVMUKSRY1ncYMuhTQPcJ4F9SYDVyyI+YbLi9HvkQLw4x9kjdePYWWYyDnI+R
 sTtLr71zWzd/2bZ/SfY4PbNsOj+06S3QAAAA=
X-Change-ID: 20261227-vl6180-samp-freq-481ab2da168d
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
 David Lechner <dlechner@baylibre.com>
Cc: Vaibhav Chahar <vaibhav.chahar26@gmail.com>, 
 Abhash Jha <abhashkumarjha123@gmail.com>, linux-iio@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798374487; l=1709;
 i=vaibhav.chahar26@gmail.com; s=20261130; h=from:subject:message-id;
 bh=00zSYSEh+OprYxA6xuKyj4DiWjisktl8ydVA9z1T7gM=;
 b=GNjGCRzJUH/Q+S278Xm1uNbtiqss4YcKxzERmw7X4R16cucBkIP8LzGc7scUpRsNT4MEF4RRr
 vwtjG83M2hAAPEuuELQRRKG+oz3meuiuz+H8wIqtT5axAPiExecyIbk
X-Developer-Key: i=vaibhav.chahar26@gmail.com; a=ed25519;
 pk=46RnObmnPXqC7Gk+vqKgF6SXCr97IKJAgo1wLxQtosk=

In vl6180_write_raw() case IIO_CHAN_INFO_SAMP_FREQ passes val to
vl6180_meas_reg_val_from_mhz() and return value is passed to
vl6180_write_byte(..., reg_val) in cases IIO_DISTANCE and IIO_LIGHT. The
value of val is being passed without checking, which converts it to
unsigned value, in case of val == 0 it will cause divide-by-zero error in
DIV_ROUND_CLOSEST() while in case val < 0 the value will be converted to
unsigned value making DIV_ROUND_CLOSEST() return 0 for period so reg_val
is set to 0 instead of returning error.

Reject the case val <= 0 || val2 != 0 with -EINVAL, val <= 0 prevents both
divide-by-zero error and converting of negative values to large unsigned
values, while val2 != 0 prevents the passing of unsupported fractional
values as sampling frequency is IIO_VAL_INT.

Fixes: 5d64ac92c7aa ("iio: light: vl6180: Add configurable inter-measurement period support")
Cc: stable@vger.kernel.org
Signed-off-by: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
---
Note: Not hardware tested.
---
 drivers/iio/light/vl6180.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/light/vl6180.c b/drivers/iio/light/vl6180.c
index 249d383b52..cef5a87ed9 100644
--- a/drivers/iio/light/vl6180.c
+++ b/drivers/iio/light/vl6180.c
@@ -495,6 +495,9 @@ static int vl6180_write_raw(struct iio_dev *indio_dev,
 
 	case IIO_CHAN_INFO_SAMP_FREQ:
 	{
+		if (val <= 0 || val2 != 0)
+			return -EINVAL;
+
 		guard(mutex)(&data->lock);
 		switch (chan->type) {
 		case IIO_DISTANCE:

---
base-commit: 7ef6c02e7230f47fc912cb0c86b7720814ae44b4
change-id: 20261227-vl6180-samp-freq-481ab2da168d

Best regards,
--  
Vaibhav Chahar <vaibhav.chahar26@gmail.com>

