Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790505;
	b=eU8WDlELQZdx5ZF7mrx1GoEyBXEtoMr+zHBBvHrO+v4gyxhe9alGTO2f09uAFiduBjoX
	 eGZsNhYNtKlENHh6t4d5EyNRMy/m3xBmfj4kCdJ+946Agc5By8Z+0nFNDkvUPbJz8WTRg
	 kKEwNzrmtGWmkehnTsz32F08VxE68dZEZt5BK2cKgzBvROG+o7Pr1lA+Nn/amKkpjD3PM
	 6nq7z/QKXxBXNVBHz9hjDBd0cjRT0pjgVE1MrB/3futYqfzHYUzLSv9Bli/V0GoTPJOeI
	 bd1oC9dpxkWqB90NDwk2V3EnZ0AmaEsiAjC06s9GbLtr4UbmMi9lgu7Ey/1CUCK9RoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pxYiPj637PkAcgb5Ckr6fV213yFL7UtKjxEkIfRbKc0=;
	b=h5ILheX4fTKG6zceO2pU3qzWljFtQcprbrhQX+0yhoLjN0g3elIxSf2PdqSo4iAYJXKT
	 sp6EssTRboDZb3i/WlldjIxIckIY2rlJTnMTe1yu0K2tIQ286QhB150SiyO8YWF/yvVjS
	 xK2EpDME6hVcB8b96C9muB6rj2k6WFz/IF7F6OuUZYE7J+Tl4qYjVcTR4ftjqa0r/x01R
	 +J54Z90g4OFoqiKyURBC4jTyWbzXZPWJgWVkQr2JjsdIdf+XtzaZ8LMFSkVbgiUJXBsL8
	 VGqu8UaEwteZ4mtyA0jYNzMeB5pYkOOebE4c0bUpBSzlrxAuzNrFSRPmy9AHFxqcXFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dGMkAAqd;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8181606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 08:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8181606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dGMkAAqd
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3c4c09c0cf6so43299781fa.3
        for <linux-iio@vger.kernel.org>; Fri, 01 Jan 2027 00:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790503; x=1799395303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pxYiPj637PkAcgb5Ckr6fV213yFL7UtKjxEkIfRbKc0=;
        b=dGMkAAqdczwVWzqdDBQgvQ7UU9GHUZftHsKSTFzstuFG7M48qMhJ7zVgxoVegs6TtT
         LCXwyH/HECxliFnycRlsyLbjI1N491zunF7WE5XTwSqCUrGWrj/cY5b84q/Gkutpn4+J
         BtAoJC0jSohbD+Gm82tmKBQVGW/Y5VG3JHlF11RsSBHxZypLy26BPm46+QVjkhiJyQAz
         RnmlzY3nhV47gAhLZCmQ6nrOe7PupcaG/GZxV82TjDAtEeXzQ0dX55eT/c2lOF/fZzP6
         +t7TCwpl8GN6wB2Y1cDwSXXv1DaZGxEWemeic68yLqe5JYC0VBvM5tZSC5Rz+AxxTtXS
         F23w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790503; x=1799395303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pxYiPj637PkAcgb5Ckr6fV213yFL7UtKjxEkIfRbKc0=;
        b=bKjUswIsQFP+N7nVABKMB+8ECIAoOXOWbFcpmN9PZMqC73PpbaRxhOuyKGLAu+CZay
         w1yPWXBnFvXsjayGLdxwsTRT0NCnFevf35mFZOiX0/c5cEP6BRkx1AnWCx1gx8GuEeX8
         3/I+w17vFuzS/t3MTbqCIeug7PRqKAh/wqlClVM6qE005Ji/S05CorGImfL2RRsz/Pau
         B+8G/z53SBiNCRHoD6mPVHhP44vh9U6LvCA1Wws65QZPyNm4ENfsGDs4ZTl6nRjoxrZo
         sWrdVdg9m+Nd9QPEszVV1nLthg70be0FtJwV2M+Ub2zVNhFvODb2rPBtEFfFcsf71rOO
         trLw==
X-Forwarded-Encrypted: i=1; AL+hErFnNC9GhOP+GV6agBmbJIsvSnS4smB8G4xoF8kL4MBdiFUovSkAN+p0d+psweZGVQ5lAL6YtRsTo4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/nAepsfIAQsB+jO94wqa9t/bEBmgPLYd14J8wYqkvx9PjG6CY
	/cqjBDtKyMvXksIAGsB/kTHkxOwYaIoQmOiLVyI2c58oLLhN/n1EzjWO
X-Gm-Gg: AZFdTZfPxZ5aCj836hY8MSDSkrjMdmbu4cG5OkW/90fJ37PsPVQsNYNj0c1+oUKimVt
	E+hZOMTfoPCPjEnv/AaRj05jJ1jh79J6K6SoRQcDNUdTw/ftc4Bpaa4MDj4t0MRvpV4Gb4ruqS6
	U3CRffCzNj9mMPKyxTZs3KPsg37nwxEBcrMPd3meiJi8Oxqfi3GgVxf7VnXxWjXwdHmYw2hpvXv
	KWlnrjCT7g9sEKCwXkb4MVs7q3LCu3uMDpbnnjvNErC2HiumsfeN9y2kPcYtTtFw5oeFnoxazZY
	U1JfaVT8t9Ry1DENBkq/X7wJU+stC3F8bkSudqUmnJ8y7FzSfw3wmUHcyAkg51c2/UZOyCu2R59
	LmQY30UJ/i4gkcppKHD+a/tCQWm2hRcrmgyk4dnEeCORpt8VY5Sim8ROwQgloaYK+/85eW9tKIc
	Lrcl1xPNDYJj5Gu+siTIxuCWfylFbBzD3igdlr+ymBdtR6WsN3fso/su6T9TbULhgIeIxfIbnp9
	8KUCz6ZNL/BtTbCmx3X8crb/BOV7AI9RGmr/kROmxkdV/aCySJU+PLJpTWmNzpi6HsE9Z3yWE0Z
	Lwc79YWVIutJN2pHHglAIAgRfzUf5ahTFcshwA9FPzdj/4JKDII=
X-Received: by 2002:a2e:9a0d:0:b0:3c3:1049:7868 with SMTP id 38308e7fff4ca-3c310497a3emr65850961fa.20.1798790502974;
        Fri, 01 Jan 2027 00:01:42 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:01:42 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Ond=C5=99ej=20Jirman?= <megi@xff.cz>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org
Subject: [PATCH] iio: magnetometer: af8133j: Keep range unchanged on write error
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.478-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

If an active AF8133J range write fails, af8133j_set_scale()
returns an error but still stores the requested range. A later scale
read can report a range that may not be programmed, and a later
power-up may apply the failed request.

Update the stored range only after a successful active write. Keep
the deferred update while suspended, where no I2C write is made.

AI helped review and draft the changes. QEMU failed the active write; no
AF8133J hardware was tested.

Fixes: 1d8f4b04621f ("iio: magnetometer: add a driver for Voltafield AF8133J magnetometer")
Reported-by: Jonathan Cameron <Jonathan.Cameron@Huawei.com>
Link: https://lore.kernel.org/r/20240214170136.00003a22@Huawei.com
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/iio/magnetometer/af8133j.c b/drivers/iio/magnetometer/af8133j.c
index 352f53edad9a..683f4f3c84d8 100644
--- a/drivers/iio/magnetometer/af8133j.c
+++ b/drivers/iio/magnetometer/af8133j.c
@@ -320,7 +320,8 @@ static int af8133j_set_scale(struct af8133j_data *data,
 
 	pm_runtime_enable(dev);
 
-	data->range = range;
+	if (!ret)
+		data->range = range;
 	return ret;
 }
 
-- 
2.34.1

