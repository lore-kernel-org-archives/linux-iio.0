Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464792;
	b=IZjA7NXKIAIYN2rf98n1AUS+8Mu4QHZksN96InBpZYWV2yCiuT6mm/GLktL9UhHa3cZB
	 Y4OY0ChL0MabtspCannxP0z5AMC56PqcM9NWIZYWpvDj3DqKLwDsAlBZBCJMZ2I6kLpSH
	 ibR0rXCRVgs+/H1DxEMwWaxEK5axBQYOWet6a8uAyFuQtFqotfBEAuS0JJjVF9/yEbsNv
	 n5ugbe/A8gS462EQb6UihvF2bqU1d1nN7WG/oYRf/47ZOPTlihRy8qxzMz9YiFEWg/JJT
	 6i3TGnhSrzFT7DtTtltwps9UZ/zbXzDouFmXw0X6KTsPblOQQzFx3iihXS3fbSWCEEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4zoN5L8DDv5eWqsk+j0KwjbOB35xntYIsW2xRg5mkzY=;
	b=PSADFf7efWLkYa4p089rlzrZrgaGUsjpxi4kBEOQtx0ZtBiAZUHz4LOKOrxmsY8ax++7
	 fn4C4m0RO1q19KzDHLjWtx3yGp0GaZvw/uq8TqfuJm3H+m/Jfyg2fxEKImjgRMirAloAB
	 9gNkxQaZEM/hYHtDE5lxu1JCxlBwrRlUmFkZ1DBRbkDHtEIQbVMPPA9NZovoAxC1l2mm2
	 bIx3lqf5/pzjEyw4/QAd/Fo+IsKBMocxjkV/J5F/RQ4Pm/9ky9dgm+hwpL7Q376UYnaVG
	 XTZYISvffsPDzENg6eid7QoQxkNOdw6Ep44tMLgYgmUGrz3ABIqLEaCtxWbn4FJ9flg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDwc1h8o;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41ABB606A322
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 09:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41ABB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDwc1h8o
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386ab9ab619so2879302eec.1
        for <linux-iio@vger.kernel.org>; Sat, 05 Dec 2026 01:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796464791; x=1797069591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4zoN5L8DDv5eWqsk+j0KwjbOB35xntYIsW2xRg5mkzY=;
        b=WDwc1h8osUQSd8aOFv+vZ84LXvJwv7hFs+6m06bIgoTVVuYFkYT8Xjv+AS3HRTwMud
         g8OqJHYM5lw626fnkVnoKiF1NWq2R8MGoze0P9J1u4Wle42DVjE/vyZE6VN0d0Hx6Uo1
         PrXM4MlL4lkurqW8//wjOl57FZ3zYJBKikg2yaaPeaomJ22CYLZC94ofihUVdSXvB6YA
         x5UcpPq/FFKLOhsf1ZEDHVhnIZBIPwHVDRlYru2ZLdn7WTqN+WEFC+qoBvOVUKCgYoj8
         BOTVqqcjDauDvwxMc4KPXKFlZNdvMkTyTdC4AAt1Qnd2VZU28bAsZsyLDqA5Iyc2NH6h
         MZeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464791; x=1797069591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4zoN5L8DDv5eWqsk+j0KwjbOB35xntYIsW2xRg5mkzY=;
        b=lx3FGbFnQbnd34b5Z6yUJj9Ua7gkIpdTMNHfQiIj/v4wz/dtU9tmNM5r7qP6oeojbJ
         P3FlzjyfN7fbUkD2UhHIq35ubOwzE9Ewsb26tYOkmb4vMV1jv/aC/W5vXwjKOXvlCsmT
         Ltg6OC5OEa72KWJmd9wU6RdEGGbPuib0MqQVibv0+TU30jZ+UVmS2ci+gKxpZywos9ul
         cVHxTwxoS6oMtcC+FcWNKEZqZtVBoHBl3rPWBfkXBZ4TqTmkNGaijB6xXVzQ4I38f5FG
         kz1KrSO8hkUrN4enifra5ooCYBh67Cp2zKvXV7QA6KR0cpPHd6C571hG2ol2NSAcaNn3
         KqkA==
X-Gm-Message-State: APuU4Z+YwSiGCtCTIKGLrB6HNvjAdvCYg9jT//Rv144/RT6sWvZwYBNZ
	+Bgew0aOIxEo33UVyNDU73/qebebPhY2ZxAYxfh1n4/IoCWLCRJIRW+W
X-Gm-Gg: AZFdTZeZz6ZAF3C9fb7MC0GrFThcSkZz5jhPcd+ruITqNjs7Dlk1dg+gxgexHvDa7k0
	ziDj8/ACXxN7uDxy15MeorkO9VS/GbO1doshTvcOYnaRslSL/8VBvDPnunVOnTUKkjLlqdP9Cs6
	rF82cz4tXQFfGoeajVd+qUFvJoNTnf0WxP16SxrsohPnEyZ0uzjb9zIoPNfdF7DtQmXrUR+nvme
	re99GBNswPqO7GX7kHsoEI58A++aEJOYgz1QBC6HYC4K/iv9m51jkDVt2ZQQFyfCog1D3P2x0ul
	DLo9O9K6EMVCoqelAMwMBjGwQO8YGpo+5smvbe5kKOaLi58NusQ3lwEjnmHwII7JnPoPAe8/dWv
	JG/LwzD35K35J5wKQEM0WpgWMPXHSGNl+52Wdh9a3Od9o5sNJZXN9N6nfDcy/V3+Ss0eDCeYX4m
	+7nWvHAJt4DKLkNZNRblWcTHJaJ44pYRfAcJa/zDrXo0hnuely/lnggeiRHRAtj4Mu6Dwju3QwB
	dkdXVhRFjoLmypubBVTtlJU9mujoyKvdc+m3q4P7JlBEf/wvUswr38GSCoast79C3pf87EiSlgQ
	iH0JwQJeNO3xzx4kcv81hAhuQI+PvafxaW/AUQldY9WqjJptPGr66YJEqHal3Q==
X-Received: by 2002:a05:7301:da01:b0:387:4034:c9b6 with SMTP id 5a478bee46e88-3875213a5a4mr4050146eec.28.1796464791342;
        Sat, 05 Dec 2026 01:59:51 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm16860064eec.15.2026.12.05.01.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:59:50 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] iio: light: cm3232: unregister the device before powering it down
Date: Sat,  5 Dec 2026 09:59:07 +0000
Message-ID: <20261205095909.47225-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205095909.47225-1-vineet789thakran@gmail.com>
References: <20261205095909.47225-1-vineet789thakran@gmail.com>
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

cm3232_remove() shuts the sensor down before calling
iio_device_unregister(), so the sysfs attributes stay live for a
window after shutdown. A read of in_illuminance_input in that window
reads the ALS register of a sensor that is shut down, and a write to
in_illuminance_integration_time rewrites the command register from the
cached regs_cmd, which does not have CM3232_CMD_ALS_DISABLE set, and so
turns the sensor back on after remove has shut it down.

Unregister the IIO device first. Once iio_device_unregister() returns,
the sysfs attributes are removed and no IIO callback can run, so the
sensor stays shut down.

Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/iio/light/cm3232.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
index 5f25452633f2..7e81b1c8ce9c 100644
--- a/drivers/iio/light/cm3232.c
+++ b/drivers/iio/light/cm3232.c
@@ -358,10 +358,10 @@ static void cm3232_remove(struct i2c_client *client)
 {
 	struct iio_dev *indio_dev = i2c_get_clientdata(client);
 
+	iio_device_unregister(indio_dev);
+
 	i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
 		CM3232_CMD_ALS_DISABLE);
-
-	iio_device_unregister(indio_dev);
 }
 
 static const struct i2c_device_id cm3232_id[] = {
-- 
2.43.0

