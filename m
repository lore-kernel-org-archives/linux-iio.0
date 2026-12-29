Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540520;
	b=p3tQnOczUZ7L5jB3/pLugl4iHuIJvWqOh8frU4ADsnfhL6licZqLRjtcSbsg/fde8R6X
	 4qVwku90DpEuTezgsAKIoGka/aQ6kgR7jsKSk1aUiK6ervB+X/avdmwpcHvVhIi/fAukJ
	 fteB+ByykCJZKLDMlfxtx0pRPFBqUsJte57G4HJGZKqtpxkWGPL5iWRSkVD/dttgV3ZJL
	 QwZIz3p/EI716dufxHVblt+GurrD42iukWvHhT8qiUzjqepGtSQjBeYpHxoJrhnDfX0DO
	 l7RHEsDOol3CdZ9qFiRL7J+k2jpDOZcKSniayKyXpmbRNILKPvKAbD2Y0ANthytQ8lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Mm9u2onRTtQx3ngh9woI30c5JwMM3rmePUsAT2Ko+bI=;
	b=Dhw/GYvRYslFNhQlF3uy9vddIcY908XkRta1s2nvI26dqTLvaqd1l8YAvvenoXOT7WzO
	 iagZIbASLMu+IxFeCQpbjU4cuC9cIokpYzsN6MjbqFZayNgD51JPWpDDSPMh+OTNj8gJc
	 Ft/PVeK15P23JByO0su65VNwgmrrUpDY7GLDBINom5wOshj68hif+EqERaoD787ExFrYt
	 uEwAOd6+eNnpzlQXfImC/rxbX3ugJ2FCR3My9Ej9/TMm8Pujr6SiArDKRfR5uJM6Jd8xM
	 Y/l9U8l5+iKwLQxc4jpy9Jhwf9cWO5kbUghCzf7yF6/A3I3MnwIO9wok2Y+rxD/Sx/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OjfWRFMJ;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82194606A330
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 10:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82194606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OjfWRFMJ
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so4083350a91.3
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 02:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798540520; x=1799145320; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Mm9u2onRTtQx3ngh9woI30c5JwMM3rmePUsAT2Ko+bI=;
        b=OjfWRFMJ5r4Bkyolb3BWfyM6wmq6T0ERb56YdIsuP2fsUwernv6K1InaxzosYq7m0v
         1RCCG1n8xGjKZMrNN8fSh3awxCGDQCa9Pt9EHiwUCoh3Uy+lYZyZB6bkWyWbn4PVC+S3
         NfhDU17V1dBKBfCJRmTw2qp8z8fjTTrQHRiJ1TcQxOavm3t2apL5G595dmBhhD/M6y9D
         CHHDEKwm2pr5wGfrBfv/lM34JlSLTMW3iGP7VLO17adRD4a00c/IVtrwWz47Y0YAOuSQ
         mM4FwerIvXQwe+NhuFrtfQ0czoc1OzOme9TRDm+GEo3chq53RODh2Ny+lqKqgv3I/Pjn
         bI7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798540520; x=1799145320;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Mm9u2onRTtQx3ngh9woI30c5JwMM3rmePUsAT2Ko+bI=;
        b=P1srxv3andJYNoqRZ3HYIbgFvmfJQbHWFHHSTzMGRQVVFcUdBtxTBEzlWn1/gr2fuo
         jap+kHk+cfZtYuc6H/FscPybXTc6X+iQtADHd8Lz7C5dKqjqi9d+kqnTM3eo7XI8iRwN
         4CsYknZrRTrmxxJzGmLT7AQ4nysd5aUvr2XHTqnot0+Pc+PNxVI/0EgCLNJ4vAiDSdlC
         mX1sNH2QcnxGxMmVa1VJOXn7CG9GYbiUvxRj4G6YIYEWzmM9jjI5tpLcluZe9LHw51+v
         Q/aRto8xhedgVaSSDWBXGl8iYRPyOfrCG0u/kHcJ1mXhW0A3G98MS+IaKY1jptsbzsju
         6QEw==
X-Gm-Message-State: AB4q+uHZlaJqzzNYQrGOiKuxUm5H1jugGaA3gJctNfY2nAXQHg6swTeB
	AfZConWgywIFsNWCXRNxphr2oYPmK+jUNnuVIXGDHn0kHJJvaLxa9MaW
X-Gm-Gg: AZFdTZcrmFLTrqa6ETnkX3ePw7ZSM0itQznSGfTTqH6YEEZsPnuS7Zt/2HXQgzJ2JUK
	s5W+dSxcTIn/Ugz52ypqUTL3XUS8ra6L8ALAnTpYJvM8m8wL4/rKjf8C8mnMHBcRF+u5uGMaySb
	s5pdWLLH2L8XZFhO5MA7ytDiBqtEBSP+ODcrVZvuqamAa00Fa4mL7FsfbHGnBBgmJqEyD4RHD/g
	sZLXAUN+9G24P3kGU2DJe4Ih2Ws4OIeAcKQE8Jzi4W2AXD9aD/h/r5x9TgPQkPX360UT2h8VlcW
	/NMHTpSCL+Aat5sILOsMKMrwr2Wx3MVJA5Sdzrm8zKRvtwn+/oNc0/rmCTUVgcBpwiRTf0rVNms
	fC+fKvNxHDMhyVafC7r5iKk2drzQs5oTVIvizCvz+rv/uuCGQaWjcepnhPnn/02lx/s4eWkaw12
	ANWq+tMvoXN1C5BXvmlIiaBdOiwgb+MX0ZCT9eeN+UaJJ6BkUEGXrZaLN7dySNKIILso7ARWhAU
	Qu18plEkRLBgODZvDH1EL/5PZd8e2rQUaNLjEjXikk/aUJTgereVZSAidaG/z9J2axLnh6oPxav
	HhE0sX+270dc85RviwmTMYIgpgbbgCe5KyPP3S+0Jl7HdJzW+DzIpPM72IhdlmyTxLc=
X-Received: by 2002:a17:90a:e187:b0:3bb:fd48:efeb with SMTP id 98e67ed59e1d1-3bbfd48f11amr14769220a91.63.1798540519844;
        Tue, 29 Dec 2026 02:35:19 -0800 (PST)
Received: from [10.16.197.164] ([2401:4900:4e28:a021:100:c54e:ac0c:b7b0])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm20401894a91.1.2026.12.29.02.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:35:19 -0800 (PST)
From: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Date: Tue, 29 Dec 2026 16:04:12 +0530
Subject: [PATCH v2] iio: light: vl6180: Add check for sampling frequency
 input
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
Message-Id: <20261229-vl6180-samp-freq-v2-1-181962843921@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf4XM2jFMgwVc+R+GRSkDjOFli42G8
 O8C7l2e5NxzF/DshD1cowUcB/EyDhuoUwS2NUPDKNXGoGKlSakUQ6cpi9GbfsLa8ROTjEypKkM
 6q2CbTY5reR/Je/Fj/yofbOe9sxut+Hl0n+Mz0O79yQdCwtxeypRza/JE35reSHe2Yw/Fuq5ft
 1xxssIAAAA=
X-Change-ID: 20261227-vl6180-samp-freq-481ab2da168d
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Abhash Jha <abhashkumarjha123@gmail.com>, 
 stable@vger.kernel.org, Vaibhav Chahar <vaibhav.chahar26@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798540515; l=1862;
 i=vaibhav.chahar26@gmail.com; s=20261130; h=from:subject:message-id;
 bh=10zVvoZzRnn6bBDbFqm/KRkehC4vLDckHNHuPmx5bzs=;
 b=gbNZ+hPvGMhqUtykhAjQ0fkHHg4MMm/WkmZyuU9e7d94oqecOQSvCOPOymUnICmuAxsHQd2sW
 zo44N2lAHYjACwscGtJYbqsZOjfmepFW1k86j6bxujy8NJ5RRk1YNad
X-Developer-Key: i=vaibhav.chahar26@gmail.com; a=ed25519;
 pk=46RnObmnPXqC7Gk+vqKgF6SXCr97IKJAgo1wLxQtosk=

When sampling_frequency is written with 0 a division by zero occurs
in vl6180_meas_reg_val_from_mhz(). When it is written with a negative
value, that function returns 0 when an error is more appropriate.

Reject the case val <= 0 || val2 < 0 with -EINVAL, val <= 0 prevents both
divide-by-zero error and converting of negative values to large unsigned
values. Non negative val2 values are left accepted to avoid breaking
existing userspace scripts and are not accounted for in rounding to
hardware supported values.

Fixes: 5d64ac92c7aa ("iio: light: vl6180: Add configurable inter-measurement period support")
Cc: stable@vger.kernel.org
Signed-off-by: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
---
Note: Not hardware tested.
---
Changes in v2:
- Shortened commit message and dropped the IIO_VAL_INT justification.
- Changed val2 != 0 to val2 < 0 to avoid breaking existing userspace
  scripts.
- Added a comment noting val2 is not accounted for in rounding.
- Link to v1: https://patch.msgid.link/20261227-vl6180-samp-freq-v1-1-9c5b7e9ca946@gmail.com
---
 drivers/iio/light/vl6180.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/iio/light/vl6180.c b/drivers/iio/light/vl6180.c
index 249d383b52..24457c175e 100644
--- a/drivers/iio/light/vl6180.c
+++ b/drivers/iio/light/vl6180.c
@@ -495,6 +495,13 @@ static int vl6180_write_raw(struct iio_dev *indio_dev,
 
 	case IIO_CHAN_INFO_SAMP_FREQ:
 	{
+		/*
+		 * val2 is not accounted for in rounding to hardware
+		 * supported values
+		 */
+		if (val <= 0 || val2 < 0)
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

