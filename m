Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516733;
	b=2+UK17pYT8xL+cmyGjftI7DoSoGUOjVSZgTq2IhX+I4CsDdaDaT+q2eZHSUGqxOQ0AXr
	 KkFXDv0TJcKttzVDH4/3Db+PNlGgTLDC+3qPRMe3O3KmDu2MIYJRD8ZzCMmCwURBkdInq
	 dSv1IaXvbqRD1yJU7SVoNdmT2yI53BuB/VJ9IXQVsVTCFNAC5KnoTeMwDgeLqhahEPWQc
	 7aXJ8GK/9DofRAubcJL0DDawbjbWXhAjf8IBzrNYX5pHyGvg++XpP/VUNW+Wkwb79ZnKY
	 tI78FgPO0rW+J7eudJJilbnkKCmY6BHoViFVlHHunVCFS7uYP1URCiHN8mY8iCap0bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R2HbRPqf2PkJ9GEjwOycsxb+qhbIVFC65s0hC+rbHgs=;
	b=PKCVZMShBoNp0YHiBoDtBONmDr+HEdJZMTHrnguEOfyemrrKG93FXU45KCeizdvn6+KB
	 ubzl+lEN6/27Oddak3d15/OzLDKF8jzSYwRRaF9e3Lw2Kmi0Ce0ofY0K5iEz6W71HpD7H
	 DzyNkAO5u5BbxlQjl6MIddUYOOw7kK3pwMjd011yYbd744aKUxmxF/mde7x39yOzlJFzr
	 nfWj0C8L2V4Euttuje9ufCXOr/yzEBp5Ha7Dgj2076DI+3AL66gZOZ9r+1jE0EemXE0gB
	 QmbTn7QBUKlBUQTB+D21hioili6rJfMySzbyhubWhA1lEb9/XHv9Vis6eL0gy2AMm1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4ZkV7qS;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB320606A329
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB320606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4ZkV7qS
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04bea9a93so6450035ad.3
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 06:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797516732; x=1798121532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R2HbRPqf2PkJ9GEjwOycsxb+qhbIVFC65s0hC+rbHgs=;
        b=i4ZkV7qSr+jBhfURp2OTOusgl/jPRDl792UdnQHOTX6RjDkNGKqwba+TDtrM63XhTN
         VdGTSo1LvA8H9sbln0+zgDdnUXt2woae4D4zjdOuQi9yzsOFrVfxvdecr81dvv2TJsvv
         UObPqIhqfiVXVGhw98SIsxfuczytlXe8LVxleLmjIqb8PkyaUx5sdQS7KShzjtob1UYA
         aacuFGzOuOz/u2xMLfdkSZFU+2R2EAx0yIvOcfFN1HynQxC2WrKF/PQqy6AKyqzp2rAz
         luxmgW9PdgCII5e8xhhpmNDB8shhPoAoKg4c/GG0XyE46MppYST048n+LXU2K4jjRZxb
         0ahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516732; x=1798121532;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R2HbRPqf2PkJ9GEjwOycsxb+qhbIVFC65s0hC+rbHgs=;
        b=0C0MsVFLo7Dwsp3jc+iIVNpriC+vk4CAdT/BQMAQCgfcebCkVsQYRK8g5ffL+NhXIv
         WaCSMvr2a4FldbGbx4etWyEDUcpjAHR77MwWF1l9UlkJ6rhgh2ieWt+7LnOOHw2RYeDw
         fTxFblIeSF+dk4qP2kampmY+XEyMNxXyPgZHjlfEQUlekSSiW8OPlURToJtt6Dn5trJN
         YjZBhzr7GvHadjgy5FDDgFIbl6r5OlIe/mcYe5+vt8R2unoEpxDqjNJ8AjuQxbArE6d8
         2tHFkwQYUBJn9weSdKKTxYzFYIuKjJD/+bzX/VVLy8dEXdV1gcU5Cosv1zDPLIRHJl67
         f2Cg==
X-Forwarded-Encrypted: i=1; AL+hErESqLVFcAmcGvn4YYLyb1QGVreWXhsaiXhjtRqfML8N1a7kyeYDCRb9xivHaUYXuoq67uCqbfAeihk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKNw8aJZl/DQNPPrM0imIWkrvua9Vor6I7TdD+PAZoo7c987Zz
	gM/pEju0epjoHuBEW5DEGeYt9gJrwevkzrgZFhgid9gmAHtRDSiWHHiy
X-Gm-Gg: AZFdTZdEI5SlVEz7PM16nRGIyVk8Sw4Z1ARVskn1KsdQiShrfOkPimCAJ7cjN8Le8YV
	i4ooCax7yxFwQ9L6sZ6laAB43KZPf4k1DquwwcmHyHzCXYpK3jJhEAyfIUsqO74Tm7cfYNQ5/OO
	wdCvmPPNnWQR0Oq75TkfgPvhLw7xx4U+xsK6q4etnxKNFzWdpvL8z2MSCULa8+XWTRJuC6kV2nh
	ZiidKwUcKQMWBCuTSfc36aoqAqLu+NjjX7QDTuYMlQOhmpz/+/OLTZ+oxQKFoIpL+Qv6OgZdRGk
	Gz/kpQ70GaLSbYNr4lT2+xwAVj+/XvOqy0lVb8y6+2AD5z0d9L0bnrHHmZP6lAAFnTlqwFNi5lr
	yk0XSf/YLhM/UTxxzY/1vKGryNU/lWuuovMBMtI5rhlcnYUUYaCxg10106SVJhcWIYnNiACl/y6
	9J0Pg5TtMuyYpwkVON+rYKQKhNyOjSPGLwQUtoh4ynLV6Q1ZdS6g4efFdb/aViHR/0Ume07nAJi
	yrthjL5V+aCB5Q4QfQuKX/GpEMd+sH9bQLN9Yf1Qq/miEDiEiUgWBkBYs5D0qmb9v3ClD+F50VP
	/YV/WJbXYmtQDzfdCwcRnvOU6BC5xXIkG4miHhOhykukJ52ATkXRSjghjXrrew==
X-Received: by 2002:a17:902:f687:b0:2ed:2856:6442 with SMTP id d9443c01a7336-2f548c78370mr18694875ad.28.1797516732148;
        Thu, 17 Dec 2026 06:12:12 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm75739195ad.26.2026.12.17.06.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:12:11 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] iio: light: gp2ap020a00f: shut the sensor down after unregistering
Date: Thu, 17 Dec 2026 14:11:16 +0000
Message-ID: <20261217141116.191004-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217141116.191004-1-vineet789thakran@gmail.com>
References: <20261217141116.191004-1-vineet789thakran@gmail.com>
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

gp2ap020a00f_remove() shuts the sensor down before calling
iio_device_unregister(), so the sysfs attributes stay live for a window
after shutdown. Enabling a threshold event in that window turns the
sensor back on, and nothing shuts it down again, because
iio_device_unregister() does not disable events. The shutdown in
remove() also updates the cached operation mode without holding
data->lock, which the event and buffer callbacks take before changing
it.

Shut the sensor down after iio_device_unregister(), when no sysfs access
or buffer is left that can change the operation mode. The interrupt is
still requested at that point, and the rest of the teardown order is
unchanged.

Fixes: bf29fbeaa13d ("iio: gp2ap020a00f: Add a driver for the device")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    GP2AP020A00F hardware.
    
    v2: no changes.

 drivers/iio/light/gp2ap020a00f.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/light/gp2ap020a00f.c b/drivers/iio/light/gp2ap020a00f.c
index 170356f800b49..cd2e6f9075d4d 100644
--- a/drivers/iio/light/gp2ap020a00f.c
+++ b/drivers/iio/light/gp2ap020a00f.c
@@ -1613,11 +1613,12 @@ static void gp2ap020a00f_remove(struct i2c_client *client)
 	struct device *dev = &client->dev;
 	int err;
 
+	iio_device_unregister(indio_dev);
+
 	err = gp2ap020a00f_set_operation_mode(data, GP2AP020A00F_OPMODE_SHUTDOWN);
 	if (err < 0)
 		dev_err(dev, "Failed to power off the device.\n");
 
-	iio_device_unregister(indio_dev);
 	iio_trigger_unregister(data->trig);
 	free_irq(client->irq, indio_dev);
 	iio_triggered_buffer_cleanup(indio_dev);
-- 
2.43.0

