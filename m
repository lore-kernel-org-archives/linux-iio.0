Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751405;
	b=5Go8m6ksDTPo48l7fLXfkXsqV1sYjOfWn6VYjv2AoFLI5o1wv8e4jXeUJKqP7e31FWP4
	 78wqtY8WURVj1iJu+KEvasP6karYlmCQRjA8mkKSX0wqQwmSseZMMm4RIzCSKWKUxSfhH
	 1Sxy61TcWDXIuK/RKYGX0b223XbDH5tuF0lkldHD4nnNn6Tl7Tcfj1o6kwovo5yAQNwPb
	 okVkzRXj2DaS7qF2wZjNMTd9+E5KnWFnRUoFzJEBZkmp07zxQRC0D7QurwTdK7LUCwE0L
	 tKe9IA4pN/RfTO9b1fXAnjgRNfDADmSOkdAKJRouWBo9YfjPSniQ7sW15U5h9Y04nZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SVGYO8IqMvdL6vmuHbd35RDrLj2PeyBFu08dSf5zk9Q=;
	b=pVTtCuMEpic7awquM2jUDtRBGyalETw/El9y96/PYHFKQfeJ+ccTQYBKy2hRPpefccXT
	 EE8w3RjA7RtRx58LQD9bKxVvR7D8knpDF+kNyH7O81YCqvx5e/OShvSN9K08EoSZd+WYR
	 B9ltF4sFD0swhpsqzmwjnzkviI42gVm2j+vBWx6TiyuUUzm2B7h57UohL6g2OATtE5G4w
	 MC9PcgHMxB3ax+aHvB4NqGrEjmquhGJavyU8zoL3GJMP8t2Ak/iqLXTXGPbmEzAlijhJp
	 +r+0MbstxfzIGakDnS68bZmFQtWTrSNnCvQmX1ZwPAXgTqellt7vQNajQur9XBIovTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2PEbQIM;
	arc=none smtp.remote-ip=74.125.225.75
Received: from mail-wr2-f11.google.com (mail-wr2-f11.google.com [74.125.225.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52815606A32F
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 17:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52815606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2PEbQIM
Received: by mail-wr2-f11.google.com with SMTP id ffacd0b85a97d-4a4afca056bso65078f8f.0
        for <linux-iio@vger.kernel.org>; Tue, 08 Dec 2026 09:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751404; x=1797356204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVGYO8IqMvdL6vmuHbd35RDrLj2PeyBFu08dSf5zk9Q=;
        b=j2PEbQIMf3UissXlNohpultC7lXLUWyURN3NIYUbUhHQEGUoatblWYgUJGGc/oSHoB
         TXUF8jVwBHH/cGCRjPBAKyQvogcbTVYIL0PhhKla3OiPlpZgiF9Sl7et/bZix/CTYzz7
         Z5VasfypVyBNzNpNFeZcfKiGC9UAwin0dKKNWs1INiSyFZgKLhM3XAP89g5p/APDpLZO
         I0GlLwv9ba4dX5scUCY9URKGxjyTpfooGNHmm3v/PdXRwAfq4kxKa655N9lrsSv4eUS9
         frAJvClqYgHFe9t59QO3Vw3Ot2v+O+kqAbpURRr+4dxTowSE75BtV4hHZDoGpLIf5Tzs
         tfVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751404; x=1797356204;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SVGYO8IqMvdL6vmuHbd35RDrLj2PeyBFu08dSf5zk9Q=;
        b=oE2LrAxCm6ImMs+KlKo8k8O8BGWo0nu49+cZoda3vt/7e842Utx+0R3BS3FUDOAyye
         5MGv9TlId+O31m7afAB/MyOxXE5L9GSS6hPJkuW2m+MuMgGLtwd44Ud8kAuVZietBGon
         GwzYeJDavi+kLmTyRsIJN9xk4TiwQomEFBlrt8Ulag/r/rQ1qT1+kN/euexyHxepdJSb
         U2h0fCu4xqkDDEnJEG5jruN4Xi4KTatRCBNdGDFSNEDyzJ9gAHDo471E4hHM+kxNe8Jf
         hkvIUQd9ISEhY8J13zAYdR3wEfMpwPt0Xt/CYsVWM8Cm+YOTjbhnYKMwW+RiTnD9ZfQU
         oFtw==
X-Forwarded-Encrypted: i=1; AL+hErHePn7oyXoT7j2/p4OHdVDcc2P9R5R6+LDUIKA4KF+T3+Kk4+aYGhN99XMKstaFShvdbwEd4aPeT50=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbqqTeAtl366GYvJupqW5ZkFCQEHrHlSbevpnB/GS2sCSl/iSX
	IsZtCB0w46mbLIb5/uPW0Tg++tC7GkodeXGBcyhBKzMUZGqFuvJfJ5bv
X-Gm-Gg: AZFdTZej+RQVZW6yrw/08juoIRJL596yzT+TdoG9z9l75srVqJNWefWBwZ151eW0pNP
	75rSKXZ8wqcDGOIybAx+f0n6ChhNFV4HNQuirzGwsteHQZbSY9+2suAhEZHr65/GCvoRjYRnvc2
	KXDfWq6QraeAMqSI+j4QxOKMEGouZfXdwrb+8QVoxkR3Fo22Lub1+gY/PMnOJTGd0+qj/6gaxsx
	Eem1d+dmWDZQNoJtxVTVGGKxPPvw81CMtCAwszCc5rkWfMU6j9v5RFHhUymRIQEPj/wUzirC7QU
	yq6cSzG+v88k9CABsAQM8+VWQrlk99KK1ApwE7a8SAC1rpOJAnM39R0ZAbp2SzXl86K4lc0v8d8
	taC3tdKmY1qxCFyKXTF9rGfzqp/5rMHiLG8KvJIMcWmWAbXELabmyOWocIbIE9qJOJr+diVLYJf
	2Wy7pgbDYsTuLxoRltAu3cUnlw1DCtIkdVhLkQX0O+dhqMZaI1orgJmeZR1S/zeb2nVSmELOE76
	BG7jWthexi+aHSMX2iM7jf80JVVEgCdMhMxzIwpVlli79cBK182OUNO+gui2Pm+qhDBITRU8Buk
	u8Y1s5a7Hsus1TYHAr9fHNSz9G0lytLOUw==
X-Received: by 2002:a05:6000:2997:10b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4e04940bdbamr78574f8f.33.1796751403469;
        Tue, 08 Dec 2026 09:36:43 -0800 (PST)
Received: from 192.168.1.53 ([182.182.201.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1993sm386990f8f.41.2026.12.08.09.36.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:36:43 -0800 (PST)
From: Shehryar Ahmad <shehryar.amd@gmail.com>
To: jic23@kernel.org
Cc: radu.sabau@analog.com,
	Antoniu.Miclaus@analog.com,
	Dragos.Bogdan@analog.com,
	Michael.Hennerich@analog.com,
	Nuno.Sa@analog.com,
	Robert.Budai@analog.com,
	andy@kernel.org,
	dlechner@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux@analog.com,
	stable@vger.kernel.org,
	shehryar.amd@gmail.com,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>
Subject: [PATCH v2] iio: imu: adis_buffer: fix buffer ordering for IIO core demultiplexing
Date: Tue,  8 Dec 2026 22:35:16 +0500
Message-ID: <20261208173601.40035-1-shehryar.amd@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix adis_update_scan_mode() to iterate in scan_index order. The adis
library constructs the SPI transaction in channel array order, while the
IIO core demultiplexes the buffer in scan_index order, causing data to
land in the wrong slots.

Signed-off-by: Shehryar Ahmad <shehryar.amd@gmail.com>
Fixes: aacff892cbd5 ("staging:iio:adis: Preallocate transfer message")
Cc: stable@vger.kernel.org
Tested-by: Radu Sabau <radu.sabau@analog.com>
Reviewed-by: Nuno Sá <nuno.sa@analog.com>
---
Addressing v1 at [1].
Added fixes tag, and tags from RFC.

Link: https://lore.kernel.org/all/20261124213118.63979-1-shehryar.amd@gmail.com/ #[1]

 drivers/iio/imu/adis_buffer.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/imu/adis_buffer.c b/drivers/iio/imu/adis_buffer.c
index 9d317b627eb..5a3d054ed5b 100644
--- a/drivers/iio/imu/adis_buffer.c
+++ b/drivers/iio/imu/adis_buffer.c
@@ -112,10 +112,10 @@ int adis_update_scan_mode(struct iio_dev *indio_dev,
 		spi_message_add_tail(&adis->xfer[j], &adis->msg);
 	}
 
-	chan = indio_dev->channels;
-	for (i = 0; i < indio_dev->num_channels; i++, chan++) {
-		if (!test_bit(chan->scan_index, scan_mask))
-			continue;
+	iio_for_each_active_channel(indio_dev, i) {
+		chan = iio_find_channel_from_si(indio_dev, i);
+		if (!chan)
+			return -EINVAL;
 		if (chan->scan_type.storagebits == 32)
 			*tx++ = cpu_to_be16((chan->address + 2) << 8);
 		*tx++ = cpu_to_be16(chan->address << 8);
-- 
2.56.1

