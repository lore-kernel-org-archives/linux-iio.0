Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880209;
	b=WKTJbBNPmWySN6bG943y3ONwpMb/Ly6amB4rZdvv9wrqYuMx3I+qXBDwj1CMMWynpjA8
	 wXCBFkz9ZDr0P9oWMzmhH4zuprf37bqBLiy2eNpXb1jyjQnotGxlEK+t7xxwYmimtrcV6
	 Hs3zcJLn6SzlpoqslommtocvQorjpWxVtSdL1iDF4tFRyoAbWU/DBB0JXblZU9lOJhhjA
	 eiDZBqvuzbMSVlUlvlZ8mg98g2GVGXLwQtBYExD2zjs9o052xxYeBkhitFq/Sjwkl8oLl
	 GRfxbUifbxBSY8cviYShQMlWDgt2NcMnEbxu/3uJqlpi3WsnaWSRTg4Q5p6oDIeJ6LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880209;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=TORczTDJ5Dx4Y59tIH/0EiDSHO54iuSCCwDod/q64cA=;
	b=DNyK/s57UPlaJN3QHjNIk2BxecMlIraqW5Abn6D4LR9qse/YxJdLT2e9dTzhZoccTDTB
	 AFBer3mihfR1e2fsUvRtv5AF7dViqYUVGrRVRTD/CTqTkHKGVERsP3H21AujRlMG1fkBH
	 t7KzRi9ScjZ76LeqlOh7oERzW/9daqoAONgUuW8rOzkCXD06V6aKwAsPvws73rzIG8Myc
	 u+i7v9OUimU5qLRKx02KYaF7Wx/MeyWiiwJRBl3ofxfvKZNS8NsW1S/wKR/9KB4Ge4vFu
	 THczGoi/CVlLw4il7FVtYIP7yBL7DxWHSDuR4arz3OrhkS1JoGecWe0vRko2FTBltzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="mpsE4l+/";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C91606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 08:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C91606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mpsE4l+/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=TO
	RczTDJ5Dx4Y59tIH/0EiDSHO54iuSCCwDod/q64cA=; b=mpsE4l+/GQw+IZYLie
	lj3kJA0Nlzd13RxADX66k2j41DpPz87KwKIsQpwkffX1LlksBbX3gU3m/gqyIjPU
	8vdKFlg/eHQynZTikOvgxqZopxIaSWifEJEaygZ1SIXCDjUQV8r6ZsIu/XbQGx3d
	TmmZoDkRUxdfxa8iNersU1f4Y=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD378aXuzhrovN8SQ--.30657S2;
	Sat, 02 Jan 2027 16:55:53 +0800 (CST)
From: Miao Li <limiao870622@163.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	crofts@kernel.org,
	jorijnvdgraaf@catcrafts.net,
	rva333@protonmail.com,
	rafael.guimaraes.dias@usp.br,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	limiao870622@163.com,
	Miao Li <limiao@kylinos.cn>
Subject: [PATCH] iio: light: stk3310: add chip IDs for STK3310-SA and STK3311-9
Date: Sat,  2 Jan 2027 16:55:49 +0800
Message-Id: <20270102085549.290037-1-limiao870622@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD378aXuzhrovN8SQ--.30657S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7trW8XFy7Jw1UJrW7GF4xCrg_yoW8XF1kp3
	W2ga1xAF4kJa1v9w48t34kWF98Aw4UKryavryDKF1Iqr43Jas3GF15XFWrA3ZxZwn7J3y7
	tr1qgws3K3yDZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUUhL8UUUUU=
X-CM-SenderInfo: 5olpxtbryxiliss6il2tof0z/xtbC8Bn9y2s4u5lg+wAA31

From: Miao Li <limiao@kylinos.cn>

The STK3310 and STK3311 chips have variants called STK3310-SA and
STK3311-9, which report different chip IDs of 0x17 and 0x11.

Both variants are register-compatible with the other Sensortek
proximity and ambient light sensors already supported by this driver,
so only their chip IDs need to be added to the known-ID list.

Signed-off-by: Miao Li <limiao@kylinos.cn>
---
 drivers/iio/light/stk3310.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/light/stk3310.c b/drivers/iio/light/stk3310.c
index 8f640ab10677..77e8b3b20969 100644
--- a/drivers/iio/light/stk3310.c
+++ b/drivers/iio/light/stk3310.c
@@ -56,10 +56,12 @@
 
 #define STK3013_CHIP_ID_VAL			0x31
 #define STK3310_CHIP_ID_VAL			0x13
+#define STK3310SA_CHIP_ID_VAL			0x17
 #define STK3311_CHIP_ID_VAL			0x1D
 #define STK3311A_CHIP_ID_VAL			0x15
 #define STK3311S34_CHIP_ID_VAL			0x1E
 #define STK3311X_CHIP_ID_VAL			0x12
+#define STK33119_CHIP_ID_VAL			0x11
 #define STK3331A_CHIP_ID_VAL			0x5E
 #define STK3335_CHIP_ID_VAL			0x51
 #define STK3337_CHIP_ID_VAL			0x5F
@@ -109,9 +111,11 @@ static const struct reg_field stk3310_reg_field_flag_nf =
 static const u8 stk3310_chip_ids[] = {
 	STK3013_CHIP_ID_VAL,
 	STK3310_CHIP_ID_VAL,
+	STK3310SA_CHIP_ID_VAL,
 	STK3311A_CHIP_ID_VAL,
 	STK3311S34_CHIP_ID_VAL,
 	STK3311X_CHIP_ID_VAL,
+	STK33119_CHIP_ID_VAL,
 	STK3311_CHIP_ID_VAL,
 	STK3331A_CHIP_ID_VAL,
 	STK3335_CHIP_ID_VAL,
-- 
2.25.1

