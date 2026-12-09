Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819381;
	b=vxJHN+rcP7lFhGxGs4MhoaejJ6r+XX/9hWWHAgXHshOQ8JD+IbgUTAPkC92qAWVxodNV
	 C0nifxpCEaganPSQ+0Dtbbe2QhqQtUS3otJhsFXnlCK//gvkdnieF9198pApxlsBgkyTS
	 MBmy0s0f6OcMeBqsvTFuO8D7kfkOW28MxlRFvvmQWhpRpIo3446lOswrO8fqTCHYcIAqa
	 b7PxAn9evSUgGDwXnfa2e898VVaBrqKbT7kVQdcDKguOOs1NAJu2BtvgxID+KkceZc3N9
	 cKX+r7MaW0ut2ceJq4oedNFrYwOO4dZjcehAgPFEeYhCoaGfxocGy9YRgGVWPS2LbxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9uGKL/X3p72xaS1bE8p4XCqmCdOz9kKx9h4/qgiDDUc=;
	b=U+h+umyw0hPrmIq3vBx8dv8ocCgQfsIleH22JJQJlzNcxEDTZP1oELK+AVBWr9IkcApz
	 dsvGvoEX3yKk9FH/i2sYfB9F5JBeyY3OmALc4DObFHxAbDOaC+LAAhfJuxsweZKBeqez3
	 /mXyMito7dk3xntn1f1L/3GxYErvJQ+dn/qC0tOoa4BI58w4HZNHeJ/oae0w4ryyA+eqW
	 bMz0JZt8r6WqGMwvwJkx7KyiVhMVFBarIeEkULesUIUbR0KvUWh9OxYFnbG6cmv0l9CNE
	 3cFK4vN0xQ/cwSFGhU3q5BPJI0JPAwQKExs8h8FxIAxjYNDF+X4WRO7pMGsFP+gsKOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vNOR4nmk;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44335606A31D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 12:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44335606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vNOR4nmk
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386c336eab8so2071428eec.0
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 04:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819380; x=1797424180; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9uGKL/X3p72xaS1bE8p4XCqmCdOz9kKx9h4/qgiDDUc=;
        b=vNOR4nmkkpK/6HrPCyYRV5hONh6Dp0VUfu8Cr3rw8u1fGt4VJoh7Kd8i7TwBu8Q06b
         7vfCxdEYyRInzkytTBbOtVR9MLzKbARtdPXF/oDUXI9wpTljouWfaJH4AKSeZqxUejGc
         F0zgSJzjTB5hFajWCacL4errlyVWVFx/CtCiv+UHB0ZMpM8+T5z3mRA38ipWgqcOi/qz
         CPshBDegUPxYMKTFlK0uMJdjrpAiyH4qrqKC+sgf6qVFBfvqTRqIEMEcTNW+QrXKekOq
         aK+paVHFc0t1ifWE2cYgyxCiaoJuAA46I4L9MxlZlJjP4FNUzk+aNQHG1JQb0BDY+pSi
         18/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819380; x=1797424180;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9uGKL/X3p72xaS1bE8p4XCqmCdOz9kKx9h4/qgiDDUc=;
        b=UBEk3sAaxcCNeQIQgX7AL4e03xgZwmqKecVRdUsKDK8ql7yxQpbZgqmkDJ1JlIEUzy
         aTDD9K20+gjFzy3HlCOgDpPxilhs8lPTUwQnQtQyP4XHqoJb6RbFi6lcYjfWLFkVu94P
         Uew47JThzWZM4ATMWbNLKUOGemjC/SJa2tyq0QU6rcUhmkPPeOl1+axdUayJQyIENWG1
         mvi7JgMpBdl6J/bOSQ6JpxSnijK05umwPzphvAOx3z+yi9//le93puvir93hTcadOvb1
         VUVyI2JwiU8SK+4Ser14QUsA9IV+LNh0OPUnFEbH7Lll3JGNKHbWi6/ce4W7t+IjF2SH
         91fg==
X-Forwarded-Encrypted: i=1; AL+hErHp+dM5wakptJmJj4lFKecWnk9bvflrvWmjwTka3MJHHudqPyDdOSrkpVPxeiXHCG/tvSH7Swwwujg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEA8bydQGvIxJAWxPn5MOrTz1dqPISRt6wJaPDxuYTadjGZmWi
	Un7Wz6u+0rq9QQBOQ5hj4w+VI6mYAJKKGtrR+oPOmC45snvx+wArmWh9zWlsUQ==
X-Gm-Gg: AZFdTZfeybBLkaxMAMB5KiWgJlxMCaCeBPQEX2kHoOE+sHiGPjutv3WuZh2uBej3Hpt
	vs7xlDuX/+4TNWdIa/w5aoyUM/r2j5/fMVJ2Jyd+c3FLI9wHzjavyOvAxOXULVuhsYbrrVl5JF+
	EbTOMnXnTZVXQEW0w6vP2zvqMztv9hYA6hQK8dvwOQ0c1+XASd1U2hm/R+szMYrkJ8hI2Rn8mvG
	+Lv//mwbP836PlDYDWOzXJ6QFKAd3WrxRUDBfGvalvw708o3sYhBk5dDDbB66kdw/9LgYja6pfV
	y3EQVueeG8kc75ENY89V4H+mmlaUGTtqkA0FVnVhghQ58Tfk8NJCecJJcBulEJoDU8vrDyj54ct
	Ek6Iq7hPubCBQkv/oDeBKuB12Vk3wXIp0kh0t05ffS3kTZNo6pHjDkEqIqXuNZZspStpf+lRm/4
	b0zzy75TzGB2CMaBjgZtxT0YOg/YC1MvZgsGc15/stwX78WqGolQyJn7IOlVXplCKoMD43q6dcC
	4vLyFVk51Js6z+D5x+Cu9AZ4MAXiOYTdNzDPeAESlK9yQ3RnGO8T3bM4n+hufVj3d8kjSX6vzmr
	HFZMf40biFfclPRTcmZk2/stPz7I6oRQm9VTYPctbuSCCylH/TZC6p1EO9H5wG1FrWqg5dw=
X-Received: by 2002:a05:7300:b09d:b0:386:d9ab:5cf4 with SMTP id 5a478bee46e88-389abcc0f51mr5965528eec.3.1796819380261;
        Wed, 09 Dec 2026 04:29:40 -0800 (PST)
Received: from localhost ([2401:4900:1c6f:9276:7ac0:1dad:83db:ca84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm8806498eec.2.2026.12.09.04.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:29:39 -0800 (PST)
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
Subject: [PATCH v3 5/6] staging: iio: impedance-analyzer: ad5933: drop casts in clamp() calls
Date: Wed,  9 Dec 2026 17:59:00 +0530
Message-ID: <20261209122901.168754-6-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209122901.168754-1-punnaysharma805@gmail.com>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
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
    v3: shorter commit message. The diff is the same, only rebased onto the
    reworked patch 4.
    
    clang builds the same code before and after (objdump -dr of ad5933.o).
    gcc does not, because it compares the value as int now, and only
    ad5933_store() changes. In a virtme-ng VM with i2c-stub, I wrote every
    value from 0 to 65535 to settling_cycles and freq_points. The return
    codes, readback and registers are the same before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 94c5fff77949..2650b8bbce4f 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -441,7 +441,7 @@ static ssize_t ad5933_store(struct device *dev,
 		st->ctrl_hb = ctrl_hb;
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
-		val = clamp(val, (u16)0, (u16)0x7FC);
+		val = clamp(val, 0, 0x7FC);
 
 		/* 2x, 4x handling, see datasheet */
 		if (val > 1022) {
@@ -464,7 +464,7 @@ static ssize_t ad5933_store(struct device *dev,
 		st->settling_cycles = cycles;
 		break;
 	case AD5933_FREQ_POINTS:
-		val = clamp(val, (u16)0, (u16)511);
+		val = clamp(val, 0, 511);
 
 		dat = cpu_to_be16(val);
 		ret = ad5933_i2c_write(st->client, AD5933_REG_INC_NUM, 2,
-- 
2.56.1

