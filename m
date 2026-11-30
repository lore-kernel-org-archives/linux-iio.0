Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025659;
	b=DmW65Pg55XfDzPNbXTSP1BTCr4togmbR4SYc8UrNgA0AHx7ui9N+oySQEuIuOasQpkYd
	 QLh0fYuJWUi83fFFl/eOtDOVeXKIOqD65UZKK9A5knc84RXUGweBIMHxVjoWQ8mCdZvwt
	 amp8c6s2agCIQSV4DI95VO6FAkC1adbXP43UjD56oD0cEdPApEgNdeVMnLPy0AlkgR/2D
	 PiID3cDmsXEBBOC13yp1+t8lQNENQIK9BmO0uPH0GipgJQx4bDdbI9CUMVNBJSOoeLmn6
	 Yz+Y4kuUZOCoTdB4PhFOgZmSUrs7bq3ikkVESSS/F4Pdqk/PcdGsHeXqd/v2VepVdwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=iM2ApvdXnMIv8DFa/fkvKwvRuFUufwz+TH+g5gxRi6M=;
	b=icHbOai+n+8h4KnLB7qrJERlCRQR+Dpcjeq0Re34RzGJmww/tzRGqtrM/oyzIftoIYDU
	 TXJBmSONV8z+6ZVURpeBrN0lWA3Mgk7uCAmPy+i3c+f/5FhcDiTouKwPv8FrTJYtiW3K3
	 9xvhiQQTv9BUdr8LCEVATOxySwfyrieNWdpDOXu11dPBZWGdSGmpSCh3IusIPoFtOwlOv
	 IxBRr+NAXtyzcM0o13oYrjx13fjY2G25ZsxkQvOQBBSqjn0rbJMtjwprtV+vgMr7GkFb0
	 IWBuggRf8AUoYHytWlZGzWWchjG1GdDK4+ejVTsYEFiRkon8yQtgWA1yWdETWAhRL5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EcRDr4sG;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2708606A320
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 08:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2708606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EcRDr4sG
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso4092139a91.0
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025658; x=1796630458; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iM2ApvdXnMIv8DFa/fkvKwvRuFUufwz+TH+g5gxRi6M=;
        b=EcRDr4sGB8tF/m2CZCzkRZfpFtbqqmIlGyFVV1m3RcA4JU61CwXxCKDC8M5Pz6rJsf
         689iaXUdFGArxiRYcvulLWd1ecGtH0J9E5ZC24rM/J0rxW2kxebWLIyhQNCt/mVVDw4P
         1mfH2ACRCCX8YIZwLoeJQ5P3DFLfhBSwljkHtYVlMKxGfjjQN3je7O2n2LOVjxgW5zGt
         nGiq7QRB0r+slmFORDdSdk5Bo7u8Zx1PPJHcllYOHwZtQgl/SSh4rbaKry5WfZ6Zn6H2
         ZiEQhDzkKaCiGAn9nk/F6miS0TdTxUz0OoLvpLGtQL8LP1U5V6kBYNWaPzaitk+aJj52
         uoQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025658; x=1796630458;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iM2ApvdXnMIv8DFa/fkvKwvRuFUufwz+TH+g5gxRi6M=;
        b=jgXYMMb7vyupEit24H6vigWZa4UZvAFS9yfdMtkfSOyAp9L/lswHViRkL7L9QvRHKT
         moiQ/s0x4jCRO3H7YP5uXn6ZRkWehlAozVoSaXVbRYFLkComiztVzgKUGYdX/8YmXRzJ
         2rcp7BBakpaT31lUWAN1Az5LrkIIN7/Ra2HYJKLwI0ar/ZQXdS1UeLms4fmAuckPNyTH
         psNQ68q7SBFvyCWEZfpXKt9mpKHHZtshmfhzEiyyvpyVKd/hS4hdLIoB/adh+lChHCQd
         dWeKCMuoUVvyAQ0BnkIaJ3hcW6ZNjzCt1BCHAKrd+7bwP/7iuVOcPmh6PEtEx7FNO7nJ
         jtOQ==
X-Gm-Message-State: APuU4Z8u4VZdWUohhp9cKYIAqVId7azwhYMnq9RI4xwo9eJRIrQTvb6X
	MRORVato2kqZpU5vfU2vCv2n0D/L91zrBFbmsVu46MIlnXfO2WEwmnv3sjJwIg==
X-Gm-Gg: AZFdTZcVq4Ps88ifsXZy57MDCnDBiJOyWrmj7Dk7UDxZ9GONs8720z1Z6THwZXVGHlt
	utM5MV1KFDXnEuxDdc5jevYM6oQnwW90mlcwjJueCzH/KWv6eHIJAYpD76jUi1IVDfXj22+SC2b
	dSxbAW0mO1/kHdNJgUWxwczl5r28QctjzvXhend4EOM6x1BtPEfCDd6XnTmllx0UvNxFdHwRSe3
	Nh5vjcJWAKk8tIWiwOEYYW8REYuf4i3SI+SRw28rIOTwC0sUVoIRXw/YBwjrHebdLAmBVXbli+6
	H4qqzhkv8x5H8vg6YAajRtB9+P+zrGki8ztu8DCTdElhpbqdaEdLGHZI54hqZW6RzMaBPcsnDRW
	5kSyiB/OtlzOZGRM51bm800SlwCRfhGHBZ3rmudUUMviy3muYKwl0LrHOWFb1FXTZpUw7UMHEa6
	Ba01rOFvVmUnoA6aZ0J583Pyu1n78GHSQd2eaW9ztkAXVShIfagGoyY6iPgzYSfgovlmG5hpMD6
	IXKcTp8vLDwksSB84d6s6hyzvOliSMyXh+8N2xMVsIBDIg+49hpxcVNffWUdil5K9l3oUHrhqZi
	5YaSDR5RoLQmp5WcEcwZ+tOfrRn1HLRlEZmsRLiOKLsyU64V/RV/LQ1C4l91Z/K3xRPVBFnBM2X
	fe11h06KpMcHNNwSVB8TlkRNMxVEZN6I=
X-Received: by 2002:a17:90b:2c87:b0:3b0:a37a:230a with SMTP id 98e67ed59e1d1-3b41c911819mr30823082a91.25.1796025657790;
        Mon, 30 Nov 2026 00:00:57 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25116207a91.0.2026.11.30.00.00.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:00:57 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 08:00:55 +0000
Subject: [PATCH] iio: light: apds9160: Remove duplicate assignment of
 chip->client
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-apds9160-cleanup-v1-1-2328fc0e22f7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrBuYaAnaq0gX+Rl1RGLI1CKId
 zety2/x3gFCmUngVR2Q6cvCayzQjwr8ZONIikMx1FgbrRtUNgXptEHlF7JxS+rZdKZ1JrQOEUq
 WMg28/5f9+7Zsbib/+X3gPC+29uVpdAAAAA==
X-Change-ID: 20261130-apds9160-cleanup-43968b6d8b00
To: Mikael Gonella-Bolduc <m.gonella.bolduc@gmail.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0

chip->client is already assigned a few lines earlier in apds9160_probe().
Drop the redundant assignment.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/light/apds9160.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/iio/light/apds9160.c b/drivers/iio/light/apds9160.c
index d7e0924b8..dcde9d5aa 100644
--- a/drivers/iio/light/apds9160.c
+++ b/drivers/iio/light/apds9160.c
@@ -1518,7 +1518,6 @@ static int apds9160_probe(struct i2c_client *client)
 		return dev_err_probe(dev, PTR_ERR(chip->regmap),
 				     "regmap initialization failed.\n");
 
-	chip->client = client;
 	mutex_init(&chip->lock);
 
 	ret = apds9160_detect(chip);

---
base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
change-id: 20261130-apds9160-cleanup-43968b6d8b00

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

