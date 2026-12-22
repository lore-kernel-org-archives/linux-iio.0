Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974821;
	b=kSXSpguU9fbi8uLwCeOFCP/eVghriW/GRMRD+Etsk0rzuJkXCSl2E6+tqKKBM6Q8hqTX
	 i2j9so+dNYVD5bg80ypY72S6naC1Zw765hb3ly7iGwjK07/rzzkhX0UHuwFVpGgDpm1FV
	 CEAFaNiCB2cyyl8uz3o4ByTlYVhqp22hrDVFtoSwqD+QLlUXFJCD4UYEZEoVR0+oK+XYH
	 iXYhiqxMVBuKPKx9MSegLOcgTASsPc/1AlgUfWej6EL7cylWnvPPUrx/l1qfl3t5MAVEH
	 NLGSwVZNoCshnGq4CrrjrCR/pbNuoQZDiZcfmW72JhSXgmpKC7MkpcTlZPxwSq1kBUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974821;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nb7EieCJCL6WnmxePCJcd+/1ZekQFXsCO5+lW2uf3Vo=;
	b=gzq0nUL99DT7FWgRV4JroLaQwcgsYoWntTzOu/f6tA3ksOSDtJPZ+5zYF63fG7PJ9JuN
	 33OGXkohH2dBGNMqTBGWQr6PEpjNQ0Dobk7POZyIRvsH+F+nhi0tFYvo4IVVNMZRI61k5
	 77vDgO7K9CR+USrt59Tbuf8k13uQrJa/1zFevQjuCnGjKVDg2+QlyT1HsaxsfyP0HmFWa
	 ZbiZNnQysX8MCf54NztU+ULrHxyGg5CIlPn2coiwJMpU4xhBt/8WgZTeTaLw23cBJq1X2
	 NYgeyGykP7fjAcxTq7ySn5k3rmSy5DI7vd/VNugwWXDjL+DDvDfcItarQ8ZwJQG67CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nura.eco;
	spf=pass smtp.mailfrom=nura.eco;
	dkim=pass header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b="T4a/Wt27";
	arc=none smtp.remote-ip=91.218.175.39
Received: from mta0.migadu.com (out-39.mta0.migadu.com [91.218.175.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF49606A333
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 21:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF49606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nura.eco
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nura.eco
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=T4a/Wt27
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ALXoVwBZa9aogwadleqypU5/vHPNVFgdD5mTE3Y2tCA=;
 c=simple/simple; d=nura.eco;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797974817; v=1; x=1798579617;
 b=T4a/Wt27BpDNNXAewfI/Ia7NdSt4XEArQ4MqwxyNyd6z13xOJoNuOvNj/EGF+zhDzmJDzKPl
 Ndn+TB7MtLvK5Jv25Hef86OodZ6hYVogZ8QelESqfa2hkepQgdXgyDbHHMrmjOKstNyQOcTZb+K
 LwvUuZReRcBRg89RsWg9SzJckuV9FPNHsKrS4MNLZoxp3dhNPxvO2Le3j7xPRf0jSsgLsyP5Cfc
 450HPNGrAKBMmymWywqVGG8c4AzDIZbJhzZO3zm3zRbVw7fg6jmYy+DXxYesm/sDMnFV4wgFtyg
 ZE/4x5J8u6CKOwNov/4dHQP/hwcq3xOl2KSNOdgeEtHNg==
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2cf0ce6e5e986adf;
	Tue, 22 Dec 2026 21:26:57 +0000
X-Mizu-Trace-ID: 2cf0ce6e5e986adf
X-Migadu-Flow: FLOW_OUT
From: Anton Bambura <jenneron@nura.eco>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	~postmarketos/upstreaming@lists.sr.ht,
	Vivek Desai <aqemail@gmail.com>
Subject: [PATCH v1 1/1] input: adc-joystick: support IIO_CHAN_INFO_PROCESSED
Date: Tue, 22 Dec 2026 23:25:39 +0200
Message-ID: <20261222212539.695504-2-jenneron@nura.eco>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222212539.695504-1-jenneron@nura.eco>
References: <20261222212539.695504-1-jenneron@nura.eco>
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

This is required to use with qcom-spmi-adc5 driver on SDM845-based
AYN Odin handheld console.

Signed-off-by: Anton Bambura <jenneron@nura.eco>
Tested-by: Vivek Desai <aqemail@gmail.com>
---
 drivers/input/joystick/adc-joystick.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/input/joystick/adc-joystick.c b/drivers/input/joystick/adc-joystick.c
index 71aa1f07bc443..fb10ff4a75546 100644
--- a/drivers/input/joystick/adc-joystick.c
+++ b/drivers/input/joystick/adc-joystick.c
@@ -41,7 +41,11 @@ static void adc_joystick_poll(struct input_dev *input)
 	int i, val, ret;
 
 	for (i = 0; i < joy->num_chans; i++) {
-		ret = iio_read_channel_raw(&joy->chans[i], &val);
+		if (iio_channel_has_info(joy->chans[i].channel, IIO_CHAN_INFO_RAW))
+			ret = iio_read_channel_raw(&joy->chans[i], &val);
+		else
+			ret = iio_read_channel_processed(&joy->chans[i], &val);
+
 		if (ret < 0)
 			return;
 		if (joy->axes[i].inverted)
-- 
2.56.1

