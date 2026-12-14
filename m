Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260019;
	b=rWl6CkWKORS8/D5z6Nr38G8bMh/zBAxXZzqTF019MO9/9eJyCg2Q7M5TgeX8hNhZxr97
	 0s1Qzoj0SftWqXnFSjMGsMTx4ojDAAvw8DQ75PCjHNHjk+NoWBFBPib0CZyRgCTA8mWRI
	 wN7bdFdK4foPrMVAgYw7EUneFHPAgfj3Kl4HmGShxsEChThUDmbUx6N9e+Z1ZdgcclEeC
	 8d6Vhlp2Y0NZPV4HlPbEBE5kP9wyPutqP14tirHKVZDyhdYprIgjK0nmeNKjBaMRph5Ib
	 U2yfOnnysnLnWAW66uhtxnx0zWkZj7FaCqDFGyJ74P8VCBjfWi/jr7452OOz+5oNZ4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B22RESvbWyMscmKHZDoFwlX6KnsdPo50F3PomjB665c=;
	b=wf2CGFgv3LdwpykFtZItnStIyWRx4TM3d9RtCrGd2/zLc+/SJ5Fi43FmnM+ynND2ctsb
	 sAcs8E39G2Vv1eT9vmo7M9PAwvPdAdemV+2dfJgObXMR1K5rO6QVUUrwKCR6YkRLB1pAq
	 Q+Dtd2ImLNanMqJPAvtup/QoOztQiYI4G6iLcOQjda8B3UE/rsQY9bbilcD7gYZcwYKUo
	 SG37RABLkw7kQWdogsdHz3NNmTRmxMK5DZXbnNIKkuahFPFy/eTslIbFv7IehRN3w9hvG
	 dgAWi5QRTmkYALxAexRdHy7i5NY5z0jaITjU1NXzcmRUYSzU31JVgIVBTBT2sQmSpMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vv1JZeXk;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C74606A688
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 14:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09C74606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vv1JZeXk
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f49818eafcso15553585ad.0
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260017; x=1797864817; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B22RESvbWyMscmKHZDoFwlX6KnsdPo50F3PomjB665c=;
        b=Vv1JZeXkAiGCtLkJ+3MRGo+EYMEbywMPldUbhszZ9UGzUgVhSgYsS1inrG600fT8vh
         9YIj1TJm0LbrAeA+wzd42Etqk8jXM3kDjTjAiGHMoxHjk8uXATN0sBEoOvcI2JDrrQSP
         9G88SqyMKUHU+VhMhvzcVpVfCLgg01EkJk8437DWnHVBFnuLs14gfJxf1q4yEZseofnC
         zB+oqpnHDZij1/mvrKXy5y7vClwsnxitd4bEzpe0331Z2yKf0UKYz0BsC9g3ze39qI7b
         DGBoxzF5KN0MCEx4Ix2qTVmjE/Ihxg9fUleEMbiI+omvteoMJJfAPbTyjCuWX2uh2hFz
         mHUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260017; x=1797864817;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B22RESvbWyMscmKHZDoFwlX6KnsdPo50F3PomjB665c=;
        b=cj5c5JK42d6Zpk7ugbl42inTUXyqRbR6qMAVsxmIR3GkQHoIjhFlXBDs817TnQHt8l
         14dF5WjwoQc19HeZLsZbj/zYTfdCx42GhPRMWNXrOcsO1z+3uErqsa9mf2Av6XRp1bc2
         KFIU2i3G4h9zzLVbJgJiCAAbCpr62o5a0ZnGjsKuHao+CyAvAGyZOechu+F9zqPXJ5gv
         CXek6imR2bDzB3i85K73a/RdX/9+zLJqBVbLMpLdF2sBHywL0IzP+hCBlWqR0kpvd2HA
         NiLofxDC/a9zDRVclYHfjRVg9ucyTTMOMD/AyqT+IoNM2ga8qXKm6BxRirNMjVdxvXhS
         LHow==
X-Forwarded-Encrypted: i=1; AL+hErFdYe7kCWzqbjVaOCtkRmEI6L5+nAbGqmPGNkLUTMSStH08tWWg39SeQdsNRFW+gg+i+3GoGwwl4/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQYVGKtDqd3CFBHTx/ej4Ayc8TgLqm1GzE2peBIcV7qvaijwt5
	EEdw786XL7iy/6PzMT8c4hh446SI5bbKpOIVev1Tap3BPNOpO26GQJSF
X-Gm-Gg: AZFdTZfm37JXAgFK7ljs2q53u5uA0Ps7mDl6PKMvHOQ6LF/NV3WaSwKVSDfsdTdyI9q
	DCiaqxfECz7VMXXskLt2DnoUBFQQGtQrpL4hOThGuJaN6KleuwL0qK9/JhtZe2Sjou3Tb2q6+hP
	d87yMiTxpsObeJIZMiO0Ge8TmZU4pCTReWwueu5FVU8ut6HESEYDxYNqq8ib7RBKUmobeG4LfF2
	gqHnLBk2OrGIVHT2Cag4z+lom4DF3ML9DWGhOJ38uoqLrT+r7MP+Xji3TQTeyDA/tneQrJEgU7t
	Of1sXS//Ze+425KSV3YVDdHjgDVtV8k9kr2M3V1DJtmKJFCEuju8YVSOXvoIzbdk13hCl63/7lj
	rvTcKXOzDoxb5jSYHEotGFKbIuL+aSkpyLIOenZUA16aF09Bmoot/TJ3HFlTFuae+FtHdOS5TcV
	dGrP8ssZMiOu1XnO+KIxo9ODRAWUlVwaADTLOifU00di2A5AQRHnIAjjaInDbP/wa1XI9Yhkeyu
	5ISIBZLhpVSuTKgOAV3DCbHwQkl9wFNhqUzKsD1MNKBgh+63PReNKz2U2nNP+24XTY45fKkCkJc
	7zVZN8zlVV1x8Hk9rPQpJvo4N8MWq5fz2/ZT5N4H5hDfsl1lXF19JGWVAJsFse9RKO80zca8HHI
	8IDxQWZZa/COR5CKonWujb39K3DC74K02AQUjfA==
X-Received: by 2002:a17:903:244f:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f4a91f5406mr54864485ad.8.1797260017204;
        Mon, 14 Dec 2026 06:53:37 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:36 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH v4 5/8] staging: iio: impedance-analyzer: ad5933: drop casts in clamp() calls
Date: Mon, 14 Dec 2026 20:22:53 +0530
Message-ID: <20261214145256.196744-6-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214145256.196744-1-punnaysharma805@gmail.com>
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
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

Both clamp() calls in ad5933_store() cast their limits to u16. clamp()
works fine with a u16 value and int constant limits, so drop the casts.
No functional change.

Suggested-by: Andy Shevchenko <andy@kernel.org>
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v4: no change. The 0x7FC limit becomes AD5933_SETTLING_CYCLES_MAX * 4
    in patch 8 (Andy).
    
    clang builds the same code before and after (objdump -dr of ad5933.o).
    gcc does not, because it compares the value as int now, and only
    ad5933_store() changes. In a virtme-ng VM with i2c-stub, I wrote every
    value from 0 to 65535 to settling_cycles and freq_points. The return
    codes, readback and registers are the same before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index b58acae62042..775a3628c965 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -447,7 +447,7 @@ static ssize_t ad5933_store(struct device *dev,
 		st->ctrl_hb = ctrl_hb;
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
-		val = clamp(val, (u16)0, (u16)0x7FC);
+		val = clamp(val, 0, 0x7FC);
 
 		/* 2x, 4x handling, see datasheet */
 		if (val > 1022) {
@@ -470,7 +470,7 @@ static ssize_t ad5933_store(struct device *dev,
 		st->settling_cycles = cycles;
 		break;
 	case AD5933_FREQ_POINTS:
-		val = clamp(val, (u16)0, (u16)511);
+		val = clamp(val, 0, 511);
 
 		dat = cpu_to_be16(val);
 		ret = ad5933_i2c_write(st->client, AD5933_REG_INC_NUM, 2,
-- 
2.56.1

