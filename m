Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622766;
	b=LQn6fpRmK+qSxbGdOdbBqJ8GbjETr/aodqyhSkAWM3JjEeUsmLm554NuEsKrwfBgN9dl
	 ljBP77yjiLs931zJjrS7iTqTH83UIUi/q1Ls4i+5tSxc2C9AssJqgyKX9otR8zhI1+fsO
	 PzCE74+t8HOXhwoK3tMUQlhnM2xD80t96GpB5wQlmhl7vYLyAp/NJM8IkNzHK+ak84YeC
	 5JYJh1750OBbeT/1IMH36vyq8zJXSoK1fRb0G8Jen5jMXJXazBLtmekdtCg7ex0Mx7Rp/
	 ACveaih4g4O3n8lipsRIT2WWzuMU5/EM5WLg1UEfhY1qYVlC0/GWwOXTCLYklM/kkAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D1/DJbQi2XlrAFehR1q0GHK2XVmKDWZQMOPy4dNZcZY=;
	b=hsrUUGYfqdQJOVHperXPy5xcjY2cLg68hUts+jWwPRml0jAZdiwyRWLbe5HseOWUz7o/
	 vxKdTFJ1cviI+Mu+8hmJOC1gZ/BfWq50PgSexijSNJWiwkXWYqxH7smqG5V/ascFj6UAl
	 kB7Ds0Zbj9tPrCVwGfQA5mcnuE0a8ACnR4XaE+0D/WOrJ8BQfJs3dcIeRhoW5gC6GfYDj
	 2TG0oOhE21w3LZ+M8mT4AIJoyo806nzoUU9K+wuH8Pl2xCxEFsBRWucOzLc/T1aUGJNbJ
	 Pr5hx6yH/p64xPvKIfQFBn93VlLN7z2pNfNfoWPxbzdfcRLUOfR/VQUwK/rEhAiV/Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRotAvUQ;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0490606A687
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 09:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0490606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRotAvUQ
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38d03109f4cso2718055eec.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 01:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622765; x=1799227565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D1/DJbQi2XlrAFehR1q0GHK2XVmKDWZQMOPy4dNZcZY=;
        b=qRotAvUQYFDpHRGWkYdsko48pRocdBq9jHILe6i+n7MTHYvBqLGuOeIaLjJshtbz1/
         g47KdjH2SYhpfp6Vrnj8ZaZ4QkGeLC7VN0XUL9UvwM30h5eiVtP7xjLNnWWGwO/GvVjA
         6rsiuP7bVhC0jhSRdJ0jKZQC594tHPTZYR3vDTn+9YCW7NUO1l1tXXs1fgQk7t9q76MY
         Yjbhj8I0wxsePqntHwI2jTwKNNh6ErgjWMUuJROlR9pf8LDGjc/fm/dkNmQLRM+gO9cD
         a2pnkcJl2RPSp3ePtPF7U1Eyv/X7KC8P1hl4t0/OJxxt2J7vR76lm3+xUFN9y1nQZNH2
         sASw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622765; x=1799227565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D1/DJbQi2XlrAFehR1q0GHK2XVmKDWZQMOPy4dNZcZY=;
        b=OrGZMbK8gIeaaXhUDUhLlL3YGHicq00OeGt6sSGtQMDRWTMjvH9HvpgYcnRX3BDJ+D
         18vgh3LXFvOrPkLoytFRburLf9xZzpEgIvBn0O/u9g/qwtdPgVt870YWpqtdF8+m8wqa
         2c8epFGvoSuOpeQKhIH1YwqQDwI1S+fjnTBy66F01rePY/2og7S0eGXw5pOT/atpIQSB
         O8mt5839R2zioLOBgk9Hr4W+tvp0ngWzCAaYFspJWlYq8W4nzmW3Yxf4C3NcaDj8YG8p
         xRBHONRO7c7XPqM1euPKOShDpnfyGr6TKjTWulTu6HYJWNPRE6NfaUzqO9gLex5FKmGM
         893g==
X-Forwarded-Encrypted: i=1; AL+hErHKiHuOqvZohnshh9XOR/JTs7R6G/t2DedgxIbk9qYbSJP6tUG8OReD76LC6Dx5K4VP5OzoqZTpb3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uE76FpaIZMxvTbnZe5ldDAlzpp7tTBNEhnK0CRUywqbIO5ZXHdX
	uaZuUu8rMJ4HAwwV/7TjY/Xua1LXiZaaZtOBZqW6zIa4L7c63/ucUlyfFg0JGO9ZSIk=
X-Gm-Gg: AZFdTZd8ECQFDiwrXCrkq7NLVBFduJbj7k0nSilSKzrVGLDRmjejAYA7TUM0FoNUm4c
	2bRwXdaZnjqubnnQ9lhXw03pYRpHqM5oLzupJ41LR2LDEZVLciegg5ueMh0juJviJb6ffgYLG87
	dmGzKruJ4KEIY+lVS0dkOhJFhy6/IbamtF/li4NMMzJf/vygrxqZONhzW5711i//OgqzaQ0taDU
	31ZZ45APeu2NRpICsPp5cCeMo53wwzkyRJ+ZQso0Lv8PIDJCMN5LvWLdsxY7L4vr8b1W8ueggIz
	0uBnTS4IqKMkACJcmqassC+ZrAezgVpKRdT88gHX0sZXhl59CC0mCo60aKydghVuYooqETr2e5e
	7mQKFuSd53XvgKYV0QkHgfV4xL5yUh+1PrO0adwqJY9BcwGB+AJcdYuJLzgTMSTbS10Qc40bsQZ
	dyovtDqOmXeKyMGIJVdKaMpgJDj6RhNiye18l3CnDsLcU/bvWtz0Q0bQwYa6ppJVAsKr9gBITlg
	Fswn/8/ld2h7Nuxq/q+f7zlRtDRiFQWntKEm2733fiQRgWi1BVy6Gkf9cn7QTNI8GmnWJ4Pk5bD
	Up19f9+Bha2do0u2FETgexOo0FeqXJQlZMu32qKOE3baak5HC/WIAkSjAQNnFkYbYCn3QRMKbB3
	W73W3jUAYEzy3bCyFzBm/LK3RkqnhkKiltTZFQLbU4nbsFdB0heMVh7VBrf2hb7/jk8e9BU+j5j
	hSCeFIC2FU/pnJlUD3vV+qdaKJUxxP0wPuAvrAE9In9w==
X-Received: by 2002:a05:7301:9f04:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38b1829e054mr37093072eec.14.1798622764849;
        Wed, 30 Dec 2026 01:26:04 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm43234505eec.18.2026.12.30.01.25.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:26:04 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stepan Ionichev <sozdayvek@gmail.com>,
	Yash Suthar <yashsuthar983@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 2/3] iio: accel: bmc150: take the lock before checking ev_enable_state
Date: Wed, 30 Dec 2026 06:20:47 -0300
Message-ID: <20261230092048.59286-3-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230092048.59286-1-grondon@gmail.com>
References: <20261230092048.59286-1-grondon@gmail.com>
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

bmc150_accel_write_event_config() compares the requested state against
data->ev_enable_state before acquiring data->mutex. Each axis has its own
event enable attribute, but all of them share ev_enable_state, so two
concurrent writes of the same value can both pass the check and then both
call bmc150_accel_set_interrupt(), which counts users.

After two such enables the count is 2 while ev_enable_state is 1. The next
disable only drops the count to 1 and clears ev_enable_state, further
disables return early, and the interrupt is left enabled.

Do the check with the lock held.

Fixes: 3e825ec98d36 ("iio: bmc150: introduce bmc150_accel_interrupt")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/accel/bmc150-accel-core.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/accel/bmc150-accel-core.c b/drivers/iio/accel/bmc150-accel-core.c
index bd8fe1f..91642c4 100644
--- a/drivers/iio/accel/bmc150-accel-core.c
+++ b/drivers/iio/accel/bmc150-accel-core.c
@@ -807,11 +807,13 @@ static int bmc150_accel_write_event_config(struct iio_dev *indio_dev,
 	struct bmc150_accel_data *data = iio_priv(indio_dev);
 	int ret;
 
-	if (state == data->ev_enable_state)
-		return 0;
-
 	mutex_lock(&data->mutex);
 
+	if (state == data->ev_enable_state) {
+		mutex_unlock(&data->mutex);
+		return 0;
+	}
+
 	ret = bmc150_accel_set_interrupt(data, BMC150_ACCEL_INT_ANY_MOTION,
 					 state);
 	if (ret < 0) {
-- 
2.56.1

