Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622754;
	b=uColtEC/MqzKHXjfxvV1T4kuZWxfrBd11ZLDZzRf5Wn8rD+oAyRPBl+X1MVgg5QsVB2R
	 LOF4EMqwYDmpgDA8l/sui7JHlgbs0l9jy00hwYzx3xxMi24yQRyfdqDUTElkoj/7ufjna
	 6hqOvAkEKM+In/3UTy6Wt5B/7JR7eMQh47wi1Trta/AOSACnXQx6NLnfcd509EtSZJQ3V
	 T5FP0djuskcCU3VwDT3626FYmYf1dRVeFj3umIrRTgD2Fz8KTGrB+AhYFymCNgi6DIppq
	 BIDAq1Dqxz5nKsdJg2jVu4Y4BglrAV+alUsLRM5cP1IOGzJK00fvfdmBwZI+Cavh7GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lVy7Fq4RuUBfEPNlpniQYlMZXM9V8f9/6JPWX9kWHO4=;
	b=rFVVlHHA7dEeoKmvk6hnfV1PHxgsbhJxEomlqaA4rpscOs22UfvjNH+d6PHOwN+5qAsp
	 bHWmxeGzSFw7BGM2zjWLFFLNT+JG1YCH0lF3GmY/Qjp0RX62KoGIlPgGwdvz5punmotcl
	 vOGDWATAE3qo6louA7HJBYUV0xJC0QRr+0bzHoU4duuqRYxeWSoVcI9nDfaZ6zuieX8tY
	 ifDFJX6yykbmbkHchAZlPg2S+qKsSkwT1BlH7BzefZ9rGojP07iyoPBsxqSLyk9RHPPGO
	 k2sP+jkCMdc8sxuSSs/rVjD284fF+lgs8xsQX7nM/wu6SshnSYUVvUOAsoEQ8QGUKPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3+1CAgn;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F2F606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 09:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3+1CAgn
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38aa699ce1cso11787161eec.1
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 01:25:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622753; x=1799227553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lVy7Fq4RuUBfEPNlpniQYlMZXM9V8f9/6JPWX9kWHO4=;
        b=P3+1CAgn+AlOqf333CQKM2sXbR34KTLYeN8oEQxIHii0aR5HfRa261+v2MXDWVAR9D
         yghgKpfUcmO43mArRZGO/13Jsa2Jw8+V/t+2onb7TXTNDINHJuPGxbDt5Pj8n0JVDV3q
         E+zCPLamzuLdMXVRycpQbDwNTxuXB9qw4cXMKV+pOFWr3OR5juXQsUuMbn4ghJSJnsW0
         EkFhCvtl5ou9clBj1lSPIs5TjUlDUGWaqFHMSebpdEEOMPOCgJdrK55dL5YbbRtRDQ67
         Hzzwb30kkWVDiLdv+ilyPQ9kb2j6IVH4/oOnXRiYvjnRYh3UHfCJRqEfovkSzHv4GFvG
         A1kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622753; x=1799227553;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVy7Fq4RuUBfEPNlpniQYlMZXM9V8f9/6JPWX9kWHO4=;
        b=jXdNvPAOMAioLLsk+DRyGVOVL7BQKTZjGmLFy+5gXgLbIMCZ9ZLiQRSbKBkQ1pScP7
         sXDDMrMt8aNDzXW4GenOoYf+JiMRuVMqmDb8/a6D0xv+7qjaq7DDKSRghPuW+1qqkup8
         Ce5PQ5tvpCcO9MMUEn2xOMcw3yJViXbwX7tiLu/xhmvvkIu09RHRPCwI3/01OxKKjsGX
         mXFwDejf6XGaSmbdmDZqO87/VWZXS6KNumCjS2PJbJ3RTjEaeCANZlLydZsKNI0ftcNi
         dePQkNiFoA5P2bMOrsahxCW2h+oIbqXf21q1eWxbHv6LyGjWljFDKyY7DU8cwBIGCLrT
         tHuQ==
X-Forwarded-Encrypted: i=1; AL+hErG9kRpiME9QhDhyGaxcmG4D7Nxh05SiwQXBoWx5VMFoJQyXST7MJOfRLG4AVqGEgfr3bBYOcyE/jMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXRES7AyfJ6XJMUIdaxeIWCKJGIfApzj8o8r6G6HBzUb30Yd1i
	8aLrJEIti8FCNr+IvrBDJUObreGHQB3Wl4cCB70R871sJTIwcRfTTbWF
X-Gm-Gg: AZFdTZfzmYvMAwrOZlX0Xph56M9yO2F6cnNfUoU8I0n8IAhiyISPSEol58pGKUpb21S
	KUktAdTm7Edhxea+r6Il1xU5mlu+KdQ5JXs6PrOUNMg1pi88yPmQ6JESwzg+eNKtNxeXnpH5fBy
	V8gFmynXYvDvz/osFu2K+Ml2gI6MT04nQmJywugUWGWahCQ1XE59FP2Z5kA/dNftuQjMvJIshfK
	DKFZZ3p2grxsPDMTGV2nhF2XZaHNYxgVaqayBiMHt+scqC54ZvS3CFSYpDtN8X85J7duBA3UxJx
	LbIRuGrCnvrREvg6qQpdqhG9t9ZK5GLVxgb8FTG7vyL9oPzeyJ1K8p7n3yiicm2tdtCoVmgdBVE
	0VvsI5YNpPGlbxouEXqcs/wgeyiwCSMq9ktkRBUsBs1QrkFya4rKqNECC6fsN/pPGbjiaktLI6N
	7Vtc/pcak5PYMuaNTcHhdkVS5ldygMmFW5uCPdL7w/RYl84tV8eu2VTYyivWClsRmNNOctafncr
	29B1AaxvuZtz5mal2u8oVHSchQ8dyaP8WcuOp6PS7e+D+PpZqVquG5j59w+OzKVSxlaeU8HzT6F
	j3s3EGKB9p7tCWfqJi5YWdiefOZSBM1cTBgoUr7qSfQSt0405QLnE6z+JXp/z0P75hLYhEnesGr
	a6B+CXCa/Wq/6dkywOSNS2qZwHmWPX2qdizK3vfo2pd8CRxrlTXrP1XvGfZifUW2wemVNtTHIE3
	NM6laf40qx5kI28dMWLAE=
X-Received: by 2002:a05:7300:6c20:b0:38d:19f9:e12b with SMTP id 5a478bee46e88-38d19f9e2bbmr29059775eec.21.1798622753309;
        Wed, 30 Dec 2026 01:25:53 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm43234505eec.18.2026.12.30.01.25.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:25:52 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stepan Ionichev <sozdayvek@gmail.com>,
	Yash Suthar <yashsuthar983@gmail.com>
Subject: [PATCH v5 0/3] iio: accel: bmc150: fix event-enable race, then use guard(mutex)
Date: Wed, 30 Dec 2026 06:20:45 -0300
Message-ID: <20261230092048.59286-1-grondon@gmail.com>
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
Content-Transfer-Encoding: 8bit

v4 was based on Yash's DMA-safety series [1], so it could not go in before
it. Nothing here actually needs that series, so v5 is based on the current
tree and no longer touches bmc150_accel_trigger_handler(), whose locking
that series changes.

Patch 1 sorts the header inclusions. Patch 2 fixes the race in
write_event_config(), where ev_enable_state is checked outside the lock.
Patch 3 is the guard(mutex) conversion.

Compile-tested only, I do not have the hardware.

[1] https://lore.kernel.org/linux-iio/20260825085156.212042-1-yashsuthar983@gmail.com/

Changes in v5:
- Rebased on the current tree, dropping the dependency on [1]
- Patch 2: corrected the description of the race (it takes two writes of
  the same value, not an enable and a disable) and the Fixes: tag, as the
  user count came in with 3e825ec98d36
- Patch 3: left bmc150_accel_trigger_handler() alone, dropping the
  scoped_guard() use
- Patch 1: picked up Andy's Reviewed-by
Link to v4: https://lore.kernel.org/linux-iio/20260816234231.14168-1-grondon@gmail.com/

Gabriel Rondon (3):
  iio: accel: bmc150: sort header inclusions alphabetically
  iio: accel: bmc150: take the lock before checking ev_enable_state
  iio: accel: bmc150: use guard(mutex) for mutex handling

 drivers/iio/accel/bmc150-accel-core.c | 85 ++++++++++-----------------
 1 file changed, 30 insertions(+), 55 deletions(-)

-- 
2.56.1

