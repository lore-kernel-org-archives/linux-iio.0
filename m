Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622800;
	b=bguCIfniYo/l7WnAifr3m8gv1Q+EHlZQZohbWipT6XEgwyK4rwS4SVf8t62yziXz3W/V
	 S15/95bkJKSVYqCuSFr4O1CRv6Pj9Fa6+0pcs6FUXCc7w9JTDMU1mMzT2KoOOAKdTFQ62
	 /fp4oF+23kfawpbps2cFndSPlrk0clasR86Mwa4YndCoJ1vA+Z1LYJ42pkTmfr+8FkkAM
	 oQIQM/qGMYYQyXcp0+p6eGzrJbKjDNMKaq0ctgET4jz8epigdljQ3BuPrEdkfRDRrqqN4
	 9fEh/7QLDuMdm4vysmiL7vo0QFpAE1BFFucsuTz9h26NrEy1+TcitYU2spse4BBbJmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A5I3cBjn7QTlPE0OKlmkkvgNwu7F3ZWas7u+u6RC0YM=;
	b=T8n9cL1u9pb25S+EsHLBzsXkx5dPQOwAdnajA6J4nro3DDHfNuM95mso/4aM0yRz2fI6
	 4gKzsR0o0AdD3jPt0g9smPgGaghJo9qkTmcG/lfTI7cfOplDB8P8P6wdBbPDLQ1aBpxYy
	 zubKYL7aQBrK1ZAGf0KV7X5nPE+0E65S9HuTp5dKVfB/+LZtRPcIooD28Mx87L1/2Z46z
	 8b5QwMAUbbc7zZfu2b3l5ogebR/vIWskcyJbCT9MCryFJTjgSER3MmeFO8lf5Uj8fe+YI
	 GUGokSGXzG8fzV6buQot0Nkl2Kaf+lbizUray5U7ndS4/byx0XvnTZYetwHPAJyRwFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAXfXsPO;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2422606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 09:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2422606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAXfXsPO
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so13176762eec.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 01:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622799; x=1799227599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A5I3cBjn7QTlPE0OKlmkkvgNwu7F3ZWas7u+u6RC0YM=;
        b=rAXfXsPOwFvPzw9GKgF9k2C3PmO5kB/b5NFY845GYZVBfC0GWTLAO18Pi62IgxtixX
         F4r+SnPmEA/bH3Qul6V086p3cm6WB3FZKV71CYMuft9O3IjjiG8U+sr26z9D7dLDdJYz
         1kON3GNHm7/lH3RUq8hbZPGT1cor6oTcrDPXHr0iTDOMAKaEuJuedny2ZM/32IOK00pI
         wNPxbbX9lRd9OyjzQSIJXQJOiT+kNjp7ICS3YzEFnoAeWKnGfANfzcz99m2wfwQhw5Y2
         GNUecNHtStHrOQ9C8cEzIbEQ7mp5WdgeSbDGaoKIeDOxHn3jVkFmsGmTv/MJ/HAfiDMI
         BsbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622799; x=1799227599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A5I3cBjn7QTlPE0OKlmkkvgNwu7F3ZWas7u+u6RC0YM=;
        b=1i9vj73xQY39sM/WiTlY9dwjvqhnvQfhcnVGwlf86qmgdPqVXQReFLQQr78xegCLdw
         xRSkRHMf6cuMolh8DwExO2cvCj+h9Gz9QEYn1b4HUHdtO4JMlCYIO5sWjCxd3o5VolLl
         EonJaQ1cRWWAv/itO0yBZLZrA/ViRaPabka2jE8RTPKIB7gd0UXFriFpcjyzjb1Vfm7o
         PTWCKm9UfnjoO8nS0aXOKORDGPFlj+43wtP2vaLozFkm+XkhQeIaRu8QpXdiqYXaain5
         aE+ghQ1BJzrsRpNN3apBqFHsPOc4O2KxfC+nkWanSWRCReAUudw+FzF9OePF/kyKC9Ku
         tRxQ==
X-Forwarded-Encrypted: i=1; AL+hErHloj34RSMkY/BJgnNwmi02Nt2MrxxIaIDEP/iNx/awaXrgEzqsw/UHZso1k0PQJ0mVK8BWUjjBdQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uETjfj5yWzdCupB0/5W6fqfHTthwKUEBWHYXykOd3ATmTRid69W
	YkSgKIJNo5F03H2Z4gA4HcLJwAkK67Jx77uk43CpYfRY2v/LZ4hZaAnbKiaNoNvRAWE=
X-Gm-Gg: AZFdTZerQuCJPiVM1caSWLj7IebLF243t+Yc2A8PqOmH795DPgL80KdHCl7Hilzre9m
	UyF2hbRs1eIf3wLgJAs/5oLugR1G/2FtTAPwuHehfOi30BHLsRj521OX50VkPiKLd9GDkjJ3qYG
	3cgzz4VLFJeNoSUEWBoJkHT8hgqVcb+lAQQEzm8eX4nO89w7g5YxraWBDsVzXLscACqKfDT9KY7
	meakONBswKWxZQYsm5h/rvI0JzicuK8K0fnnOMzrxdmjYmxL0wZowpbYLsfJHKDi5PS7+S8UlLg
	arAsQ6IpL9WTQnQ1stHXXXhcTikvSTm+wIXF8lOpR2Xf8D1vVnLiDp4C4cayDhdKqDhI5fzd4ME
	9USk1PlPBGGS5xfe2paLxvEtlgBzOJe4wUD6jG8P09QyslnXUYzuNH+mmKAhppD1rth0QB69sM9
	5hvbIQFvT+m/FedG71fpZRBGQmD9pOVnZhDd63S2Zi4wqEmOlrPWV6le95AN9eDz5Q+3ulSOeD3
	fPageRhtnTmSBQkGSM54Sacp7LEN+WFCd6MMEhQJZvEZqOfywJlVr4oEHCrLvSQzwAJHamifn+v
	Gn1xPbprhXy68Wzl9JOxKYFpODkwGxupZFBqGklb2Wg2+r+2617DBMC2k6TXJAU6F/jOlmJoMM0
	WuquKinmWX8Pc6yF8E68UPMRV28u8E+P/2iQN5gNEpmZtEu7C/NzqSbiQ8NSJ1jTerG4kYXq01W
	76OAHtRAHcXpkHLt8=
X-Received: by 2002:a05:7300:d507:b0:38a:1ad7:f51e with SMTP id 5a478bee46e88-38b145b4e78mr38537141eec.0.1798622799091;
        Wed, 30 Dec 2026 01:26:39 -0800 (PST)
Received: from mini.taild15e12.ts.net ([177.140.106.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm59638068eec.20.2026.12.30.01.26.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:26:38 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] iio: accel: kxcjk-1013: fix runtime PM leak when event and trigger overlap
Date: Wed, 30 Dec 2026 06:26:14 -0300
Message-ID: <20261230092615.60433-2-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230092615.60433-1-grondon@gmail.com>
References: <20261230092615.60433-1-grondon@gmail.com>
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

The motion event and the any-motion trigger share an interrupt, and each
takes its own runtime PM reference when enabled. When one of them is
disabled while the other is still on, the interrupt has to stay enabled,
so the function returns early, but it does so without dropping the
reference. The usage count never goes back to 0 and the device no longer
suspends.

Drop the reference in both early return paths.

Fixes: b4b491c0832e ("iio: accel: kxcjk-1013: Support thresholds")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/accel/kxcjk-1013.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/accel/kxcjk-1013.c b/drivers/iio/accel/kxcjk-1013.c
index 0f49f5a..62e2ad4 100644
--- a/drivers/iio/accel/kxcjk-1013.c
+++ b/drivers/iio/accel/kxcjk-1013.c
@@ -1038,6 +1038,7 @@ static int kxcjk1013_write_event_config(struct iio_dev *indio_dev,
 
 	if (!state && data->motion_trigger_on) {
 		data->ev_enable_state = 0;
+		kxcjk1013_set_power_state(data, false);
 		mutex_unlock(&data->mutex);
 		return 0;
 	}
@@ -1229,6 +1230,7 @@ static int kxcjk1013_data_rdy_trigger_set_state(struct iio_trigger *trig,
 
 	if (!state && data->ev_enable_state && data->motion_trigger_on) {
 		data->motion_trigger_on = false;
+		kxcjk1013_set_power_state(data, false);
 		mutex_unlock(&data->mutex);
 		return 0;
 	}
-- 
2.56.1

