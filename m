Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159011;
	b=ftVnsOWoLbAl7iqg9IjC4rLjC+nLTP5xZpwlXTfHVz04jnJai9wFGK+TvfjEaD+stmB0
	 YvWeOVfD+Xlr4vn+aLIiY6f6tBQr6rBmawh6EbA3PaR5ETn+UwM1IlIGOYxG3dv4bh6G7
	 SJGMP9raQ7zVgLgTprubuttenx/zOXBancNLCT5pZaj0fdXLEoooUAji7HoPQqAIlhb1n
	 AhiDi8Sh2AWD8GaAvpYhVxQaToUyR9WOYwuX8L9OJDlzzhVk93aKCFd8rdHdwWvdCkRir
	 TXDF0p7VisO6qoFO/uQrt1gwYmrXlcTNbXiqNGLUNjCxN2M/7mRiQseb8OK9Qnp7i9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F/Od22aOUpUmEr3eh7UQofj7IdNVqFde08wmM8tjFwc=;
	b=bJ4XYN3Lh5sJH/heT5ypTZmpn05mc6ow4qwN5NQwMPesZ4cKla+LuwxvlMbr6uGa96Ci
	 DsNLXLAJ6qJuIZBURZbWPzLdezXRQLPjLnvD25fhnCfo2zuw3As8F7evyOhMSxloeQhAq
	 S84sxa8vJCElyPklBL96jNlNk5wZRZofIKd872FGzU2u+inkL65GWA9JI7OFUBCFPi6Ms
	 thMSCoD0QrVeV0PUstg+oGmHUBkmi/OUJ7/kuMKUp8asksvyLlot1ZsEoDO+42RTFUIU2
	 1C82Wmx5Bx0gHIohTZp0fSRhjjMU0yK2AsOdnWQ/mZspX7qARXeW9CziEvFnPtBE4aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzZRmv0c;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA82F606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 10:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA82F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzZRmv0c
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf36e63so3598181eec.0
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 02:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159010; x=1797763810; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F/Od22aOUpUmEr3eh7UQofj7IdNVqFde08wmM8tjFwc=;
        b=pzZRmv0c3ArOcb4B4V8Hpsz3QqiKTgV5sTHr9Gpzc1Q/ZoH4W+7XZfjCJ8TR+NYO/q
         HSAqP7JqhzKwKAH9nBSO0sFzkaZp7E2T781nN/SEv5tNujioK30DixLjq836QwyW+seY
         GG+Zn4Uv2XJN9E/N2N5oEt5XLQM+pedK4kaZ0ThSZ6zLulIVyAQAI/9jf17EiyKM6Z/A
         rKYFwG/ZOPvjXGyWwZy0mLtB8SSGNwRUpx9cPyFQFeKjrc1qwWPy/QVzlD90dZniocTl
         +k7ivB3WUQLo2pzg0Jj+l4PwSvMt30Fy4vDOmJdN45eH30mllj6pvPgkA5S2uRuMaEQH
         rXqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159010; x=1797763810;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/Od22aOUpUmEr3eh7UQofj7IdNVqFde08wmM8tjFwc=;
        b=1vQeaM/ibkigbbdfeZeTxPxPr2nQVDPo3NE/PpGyTfBGdCo4i1Jv1wpQyfbPdZZCEi
         wfMqOFl6kTWrZirWoYLXHB2aB1yYAuRoZoBx/yTiYXzTcuFUQPOCH8QDDxatW/PMPhEM
         nAvD3GAmD87cUmKWJkUjNdXNh6FmLLC2Hhebyiq2uhYDRK80ayuxU8VqTEEkl9OmisvR
         H6T5u0UQsukp5BV7R4642ldGZRCU3tVRGmNh3VhOAdwREqO/U5pb3aHTZT+fU5txnzAC
         5rI9mn9kQhj4+nnkUYNdN8hUZ0uUoaH07uSWavwwzYnFAJU4H6/HfO5MaPBh2SF640Q1
         iL1Q==
X-Forwarded-Encrypted: i=1; AL+hErHTSeAF3VVHQAS0w0YqMChPf+Ro3VCbJsq2sv/QgSR9oZSJolxHj3Nn+My1jZZBaEqFFLtjXRQ15XI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFA1tVO/xrAZFpSkuH2q5vjt+1RtFG2KNtORXUApWySYN8/42kZ
	veCPVGKdy+IAnE8H5v3GqmnoWh6bxIyp2k8OxWo99Irz2eOc5wLi4xtN
X-Gm-Gg: AZFdTZdMcxEbOQ57A6pw3kO5JDEYnbiN3Ani7UYMX/ZkLQsL+PYo0vNxwDpknjxI1gK
	29hbq4Ssz+WjZHsXfkR92fGYIFOYwaaplmA9Nf/ZcmHarq1A7tAo1kIi+KU42PXOjKAa4FGH+Yr
	IKm5NtleGu48/yZy8DL4TVK9tG896EyMZ0dI8kGjfHdngcA5Z5Hq5hW4jfIfDgjpVfjbvm7SMFh
	S+FYkIVA6Cf+RaiAisCKEfwDNfFvWLpqIVXxiGF1Ht5ilhEskwCPjzpu5fOsqiZOpEuWMLPAl5Y
	5EWBEsaY5tp3RN/wryIjjq2ApASI3fzSW1ovnNUdbpFSagA3Vl56oCLlZ+TvJw60l2rMVqWywv0
	KVs9xM6URRPenqfQKnEMqlu0RL60xM+1UCJT2OsB7kRpb+FMY8+HCTwNmUhoaoBkgdx8bU4Hi7Q
	1iRm4nOWs0+aa3ObUob2NGblfjw//zpPaFlTKZ4Ldt30OSFIVasQ70fj6OQLmGNYX8vcsRzAAKo
	0BscfIkqkjMGy0JgQDp67DZbXLrug3oXLCkub8L7vxU77WFtQBKl4Dkxd0p+nFiZGyon6REfS3F
	AeKi21gzjjeNWxziX5zbyipq/LMNORTg6TUVC2es
X-Received: by 2002:a05:7300:730e:b0:386:1920:ea0c with SMTP id 5a478bee46e88-389fc97e275mr3560865eec.37.1797159009664;
        Sun, 13 Dec 2026 02:50:09 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aaae1sm20241365eec.10.2026.12.13.02.50.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:50:09 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	petre.rodan@subdimension.ro,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iio: accel: bma220: notify trigger when reading data fails
Date: Sun, 13 Dec 2026 10:49:37 +0000
Message-ID: <20261213104937.232440-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

If regmap_bulk_read() fails, bma220_trigger_handler() returns IRQ_NONE
without calling iio_trigger_notify_done(). The trigger's use_count then
never drops back to zero, so iio_trigger_poll() and
iio_trigger_poll_nested() ignore every later trigger event, and buffered
capture stops after a single failed bus read.

Skip pushing the sample on error, but still notify the trigger and
return IRQ_HANDLED, as the handler did before the conversion to regmap.

Fixes: 5c27f1332282 ("iio: accel: bma220: migrate to regmap API")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    This is the same bug as the vl6180 one fixed in
    https://lore.kernel.org/linux-iio/20261129-messing-fixes3323-v1-3-f01aa73aa628@oss.qualcomm.com/
    
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    BMA220 hardware.

 drivers/iio/accel/bma220_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/accel/bma220_core.c b/drivers/iio/accel/bma220_core.c
index 23eff578158c..f1855643d6ab 100644
--- a/drivers/iio/accel/bma220_core.c
+++ b/drivers/iio/accel/bma220_core.c
@@ -235,10 +235,11 @@ static irqreturn_t bma220_trigger_handler(int irq, void *p)
 			       &data->scan.chans,
 			       sizeof(data->scan.chans));
 	if (ret < 0)
-		return IRQ_NONE;
+		goto done;
 
 	iio_push_to_buffers_with_ts(indio_dev, &data->scan, sizeof(data->scan),
 				    iio_get_time_ns(indio_dev));
+done:
 	iio_trigger_notify_done(indio_dev->trig);
 
 	return IRQ_HANDLED;

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

