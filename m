Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041754;
	b=Q1hGCBKVZoTS06RGXh4aYsd1fINmpCe9mlp31zuFT6xkUr2XB1YSkiasBT70KSkC04XG
	 djQEPpDc0OK5Vn//LZFp3NZJnMi73wrMdYiTYl/0Fa9vzAZH+JAKlWLW0btdCqQhu/ReY
	 Rs57C0jbSUb8ISaV1uD0lx0b92acvQrsFabWtYbruf5Z5FrXP4y9PAEJOU+53E2V/0nW0
	 3pZujrEcaK3j2/d9W1Bx48bRa0BQKjWJVmKDWAewxTbVqXQQfZwkefMvDG/hLNXkslT5+
	 cYYKKh9of/lrJu9Vnh0m7qSm4CDqEsaYlnzpZsUeGOY/bNajtO+2cDUghvwiqEQGf8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/GUq1cks7BsNR2iJwEz1zVesxX6b9xNMXMj8JDYNnwg=;
	b=lfSFQiuR8qbM0bJj9X2Yb/Tu6pL3DLHF+FIn3mBUSIRTbseRQGMFvTKoanmEDP94XyNH
	 FnniDygSMWd32M3zWe8i48/PlWwqoFo/5Ti99PGDGPKddQDoaSqYDnarNPwTXjBL0msOP
	 MZMlC3bHbGHvhmnUNsLzgW21JvzW6YQN9a9DlCh1YbuRsG7dy4jB39K6yQhiax6AJTN7Q
	 /bPmOqHLGsxA6AWy+q0HsbwovaihLoUcsjfshvBGaLdOm2UEaHHY9INO5dR33mqCESXG1
	 XXxE4pttYnh4tz54xlw4/Fd2xgFNFSH+dorxcp6iegZ2svF/kmRatv2c+azQNijjqAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yucF9W+O;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25BC606A325
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 12:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B25BC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yucF9W+O
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so3850563c88.1
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 04:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796041753; x=1796646553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/GUq1cks7BsNR2iJwEz1zVesxX6b9xNMXMj8JDYNnwg=;
        b=yucF9W+O5RYvSmwOsrxtzGxeoCX8rHLVXFodugAimhd2sckuspzygIvMWHENNnwBSj
         I8GYAFkuKCT28avNgI/oQfYm38Lm5E8fcjyCbN7t51LqPn2cla4giBJ1+8nTKLlGhgsP
         EG2kCvG569IS5VbT08dKOl6dugYdtzZwC+ZC/fbdLvwy6BCFCUV/C3xq8XaS6piaTpgR
         wFmJmX4uEqGu80bdkRA9HUzezkdWigGz9l+ME6wAak1awXE0v+N101CoKdlcssWF5v2u
         +xgyCkMeuVxzQvmaft5ybVL87JvanqsyTxZs+BAZ6hktdPGPxVcLxJYOwcLrZUBbU9j8
         OV5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041753; x=1796646553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/GUq1cks7BsNR2iJwEz1zVesxX6b9xNMXMj8JDYNnwg=;
        b=LH+gMPHs8t1m1gLFNLNzhwdACSPysLibpITYqrdeg+tTaE8QT1vca1qEwSDrzR9vcj
         7+dP+bAJUDriErBzdOwXftWZYZVZ4a0m6/Ru6bFXe8OnV1eKYr11UoZZd67wvqn97C7X
         7qWOQXO9pDipn57PfS6Oilowx2TEjYX2nt0UMmfSsvvKbrcTf9il8yo42sECvIryUyHX
         u3XMewxusdwXMUEtJis8+joGaokQ0N1Hb3pcoVqONFPLzan036LmC5ZcsT4C2F8JrwEQ
         /BBazM14whLFakI3wyItJNCs0GHgZEO1O54xdXsrS/wkKFraYFBx6mWLsFGa35hSDF/r
         zOOg==
X-Forwarded-Encrypted: i=1; AL+hErEp97XVxLmeL/XUiM3dDF8pZIzxJR5TJieSlCoIT6RlJhP/Og1qqIDg0atN24zK8If2y1SyptEUWg4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TZJvIwnBWmPzmgYwBb/DSnbyYXo3q9DcvYiVRxN+VQRcIMDrj
	40HQQvz2vh8U2BgE8FeVVW2Ta0zGTM5jNeO0gzSZ7/MXK0PUKQbyOE2O
X-Gm-Gg: AZFdTZendAtIAbDeb/IzKCHbDH3ldGrrvxxkaP3iRcSqsAjw671aCkjm/K7gnKEQHF7
	Ox1q6AISitWsVdOfZeQmT63Bd4i7+SXeDpGQc57fzvBcyaoLd94v2kzCSUJf+O+8RZ1zKilH5gZ
	7GtEOXc74g7ojqyYHFEALh/qkQ8fJ3u3We3Tp7G5tPENXNg8KBNdDHTANfKdDlTOYKbbkzpqVTf
	WPbtkPYeN7Q447aJ+b5FbfKC/e6OVbH265U16VJ5mW1HntXQqL53yjl1wyZu/G3g2JSQtLhWxbJ
	m6n6zZJzMCYsvsuGmUcSLCeDAnQV42IG//L1sjezFpOE0ICQNiPzGNzVc5EpzxjEI3zbmNcvfET
	WZ71wXrAy1pt8u37Ti33skNvpbPy+yQnmSJYSiwjou+/9y4IROcAiMzapAeV5rFeCwjWtSCNkNq
	B35yqDOWejewIPNhvAWLJUFlIaF2Bik1zeP9eKWMxgE1gw4Ma4+ozqsM6dcBSjMvYCuqV5TAsNB
	3OIZ9MrO+unVTUvrk6P/gRg/OgUf3kD+WhCfx04gyS0g7qyzMpWN4RnsPR6fAVXx5XHyUeBVoLM
	e+6agsI48vvHVGENpEw6Xl/2IQqVGoxeHkmpJuAxGbzYKs7oz8LChg==
X-Received: by 2002:a05:693c:880b:20b0:386:b025:1e1e with SMTP id 5a478bee46e88-386b02522d2mr24649395eec.16.1796041752757;
        Mon, 30 Nov 2026 04:29:12 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm24259053eec.12.2026.11.30.04.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:29:12 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Ramona Gradinariu <ramona.gradinariu@analog.com>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	linux@analog.com,
	Sean Nyekjaer <sean@geanix.com>
Subject: [PATCH 4/4] iio: light: rpr0521: check the gain index in rpr0521_get_gain()
Date: Mon, 30 Nov 2026 20:28:53 +0800
Message-Id: <20261130122853.2473023-5-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130122853.2473023-1-maoyixie.tju@gmail.com>
References: <20261130122853.2473023-1-maoyixie.tju@gmail.com>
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

rpr0521_get_gain() uses the gain field of a channel's control register
as an index into the channel's gain table without a check. The proximity
gain field has two bits and rpr0521_pxs_gain[] has three entries, so the
value 3 reads one entry past the end of the table. The driver itself
sets only 0 to 2. The register is cached, so this needs a chip or bus
that returns 3 on the first read after probe.

rpr0521_read_samp_freq() already has such a check. Check the gain index
here as well and return -ERANGE.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under ASan. Not tested on hardware.

I used an LLM to help write the harness and this patch.

 drivers/iio/light/rpr0521.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/light/rpr0521.c b/drivers/iio/light/rpr0521.c
index 7d82efc31f3a..98f6bcb95515 100644
--- a/drivers/iio/light/rpr0521.c
+++ b/drivers/iio/light/rpr0521.c
@@ -573,6 +573,9 @@ static int rpr0521_get_gain(struct rpr0521_data *data, int chan,
 		return ret;
 
 	idx = (rpr0521_gain[chan].mask & reg) >> rpr0521_gain[chan].shift;
+	if (idx >= rpr0521_gain[chan].size)
+		return -ERANGE;
+
 	*val = rpr0521_gain[chan].gain[idx].scale;
 	*val2 = rpr0521_gain[chan].gain[idx].uscale;
 
-- 
2.34.1

