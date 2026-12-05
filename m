Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455671;
	b=sz/nPWHIwDniNH5Dlkp0+uuJiIVwWikH+RByAqMTLFPsiDk3cZ1ffTO6G6xSghnZ2TE2
	 SANVwt5NSNZmZU2IqP7bV3BrLXrfXFXmptwWD2a1HNxh9cAnlDsNLVARNNM4pLn9q0+pw
	 6Vi+EQvnQGpak11ClcNM88DxTkx3UzgaRm45+b+Mz28VyqT6ogkkBkLix3MG8kb0PGlUR
	 mN6K9fnslG5uoscAI96hCsYMlpjD7dVPaWUwhJb3fe317SlJYpRqWDgswCOsbMImEWTOv
	 GUGyxQ71WOg52Dl45fIf21pa5UyM2fgW7fBZL3DniKkIfRyKI3fRHY+uCa7jot+L5QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FYjeKc8VRCEPIbHWD8p2uAOi0NE07wTrXHJrRl1KhOo=;
	b=HKC1O5yfUi3ggO7SCPJL8ybC3Bqa2vdGcOSCjBh/OArdOuP8QKIi4QJhymlhIJpUvY/D
	 bLtBp1JzYm9k6DmjzMZ8NTkrLyq+ayJ7Ma2Uu7T1uLYnUGbHrOlww7y4eJGQ0j1x30k/7
	 URipISYWDCmPidL+e7lsMKA8q0bZCt2MrdjNEe8Enz6NHzp2z56j48s0lsEhMAZ18pF1N
	 PGaN/orbKIfzd98cjtvwlgL5cZZzElHR1gtkFi3yQvyIfuDEgKTSX4I5pqW5JhKPn6JS8
	 1QfIO8KPJopvOivCK0kK+hb/CCMBdYOu5mjphZcb/DR5FUMWLPngc30z70SbTQivWFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OMFZ2n1g;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CAF606A32F
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 07:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CAF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OMFZ2n1g
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38692f62b22so3486129eec.0
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 23:27:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455670; x=1797060470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FYjeKc8VRCEPIbHWD8p2uAOi0NE07wTrXHJrRl1KhOo=;
        b=OMFZ2n1gHhK8jvYVzV2EiVqkSfl8BhtNtyITZlzoVZ+IvwTNjDRM96nhrTEZPpebaU
         5ZB+8j0Gdth8zjd+J7O6VTLj/VuyAgMimCIyuMRbu99arjsmNxcwRpcigkppTGmjnd6S
         7AXrMzviItbaYxgcNdzZBgS7XlFHQ66MZCuu322IDrmlPzFhRBp9u276MA243DD2er16
         RKtIPPthVMSFo33A2iwd4MCISkqpy0u8WIjG0OfvSk3QHeji4Ry2BzvN7ieXBcEwR8YF
         0v0eGkCr+KnM8/O7gXTiqo1No4s04x4US5AA4EE8hypbok1E1POV6FYxk2h7OHISoeuT
         /VdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455670; x=1797060470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FYjeKc8VRCEPIbHWD8p2uAOi0NE07wTrXHJrRl1KhOo=;
        b=Emcc66zHiJ2WjWHnfqAY2DHFo4mQqcq8wWmBsJvtmafrtjNH+sL706mpB4lCcl4QYA
         VWCwfsvqVp+4EVyoGibthB/clYzen+7VLtpJM8vnQ7tkB6mTZNhvvrwf62pDLFlcffGf
         0LUWMQ+apBXo0vdJV4AopuHgnD6Xsnf5M+EHYsQ37kQmbGk8yi2kXlJEAaG64ZbT1qco
         xGo6FSSmePBwj4myaq0nJUDsjOZ0rXjM+Qhv2BXow8hgnHWUsJgcoVrKEXEz0x2aBzKO
         BtL0pGWejttQ/C5Tt2dHC783cVPvD2A+k6LoB/IybKL9ooJh0lW/YnLQbQoPwrc9FsYK
         P/MA==
X-Forwarded-Encrypted: i=1; AL+hErEZ0H/A7MbN7warneq7EJy+1AZ31WugZJ4evLl34afxKiFG32nAidxnavPcNfGSJ7hVoKbjie2TwY8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CyqDdSvUYouHMYhkLf7z/gxyS1EXJOaTn+EYdlDGYelkvZCPd
	yxznw1O70QboL3Av6rmInS8W3859z0GY1G2BIrLVQ+y1tM1n6uxlWXyR
X-Gm-Gg: AZFdTZeaC+Ty+1WW4Eia9UXnqFaeWtmwhqDTZl6vL4P5LJO5QTt4OXX/Lm4Rmw3+9dW
	H2xxCjGmUZg1/VqV8IzmzUNGM4BS7vFpfTxL6OwBsayMSg6Gt7rVLO3bkEq8h5SsOwVe8OhOpix
	mNX0LpFRopdbr5wSrxtepKpxvZpfaOAwT5skiYzEvT862+vZxCSzqD+u7SE+0xdNp9TeOocJYAB
	JG/rmCDWTo0PQNAXUIL8V2C/3T8quJXUHJTvm0m0FZzhiSkPolX+P4FVFdP6Xs+jTmsofIFuZHv
	abGH6u53Bq1QHX2NP6qsbHTW0y0Wk9KO6L7/t5vvkmwiq8nhNv+tlMtOfflY1CVxjGVdZkw4axp
	MF4P5J78mwaOotp/6lwQFY9nXO/6igOXiD5UJj0alND1AKSnhqa8zd0Xzb+b4z9AD/YGUaWKkXk
	hMnTcEu8/C1ecYd4sKNIvMiXNAjo5kGn0TZYIPw8UMLyQ1wgQqa3dUyb0XH6LcEZAGsUxdLFLQc
	9K6ecGCIRRChQztLjgTzh56Ne1Pj29kDHurMSkYdqAhvkL+/l+AzuYtEgbRVa1q1GFZJ4g92cgb
	xW2EHm72L3Xt3/dlTNJHgFOXf6mlVny6aKHfA9hAPyz3B5x/vfLZ1vYxuZwLuAM0eiXrS4Q=
X-Received: by 2002:a05:693c:60c6:b0:385:774:fb23 with SMTP id 5a478bee46e88-38752169a4fmr4320539eec.6.1796455669671;
        Fri, 04 Dec 2026 23:27:49 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:64e2:d6f4:d375:17b2:cd0e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm17698956eec.0.2026.12.04.23.27.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:27:49 -0800 (PST)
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
Subject: [PATCH v2 1/7] staging: iio: impedance-analyzer: ad5933: fix swapped real and imag data
Date: Sat,  5 Dec 2026 12:57:21 +0530
Message-ID: <20261205072727.72026-2-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205072727.72026-1-punnaysharma805@gmail.com>
References: <20261205072727.72026-1-punnaysharma805@gmail.com>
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

With only in_voltage_real enabled, every buffer sample is the imag
value. With only in_voltage_imag enabled, every sample is the real
value. Nothing reports an error.

ad5933_work() picks the register to read with
test_bit(1, indio_dev->active_scan_mask). But real is scan index 0 and
imag is scan index 1. With only real enabled, bit 1 is clear, so the
driver reads AD5933_REG_IMAG_DATA (0x96). With only imag enabled, bit 1
is set, so it reads AD5933_REG_REAL_DATA (0x94). With both enabled, the
read starts at 0x94 and covers both registers, so that case works.

The driver tested bit 0 until the bitmap conversion in the commit
below changed it to bit 1.

Test bit 0 instead.

Fixes: 32b5eecab0f2 ("staging:iio: Switch the channel masks to bitmaps so as to allow for more channels.")
Cc: stable@vger.kernel.org
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v2: no changes.
    
    Tested in a virtme-ng VM with i2c-stub. I have no AD5933 hardware, so
    there is no real sweep and no real ADC data here. The stub holds 0x1234
    in REAL_DATA and 0x5678 in IMAG_DATA.
    
    Before: with only real enabled, the sample is 0x5678. With only imag
    enabled, it is 0x1234.
    
    After: only real gives 0x1234, and only imag gives 0x5678. Both enabled
    gives 0x1234 0x5678, before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 51d73c5ab9a1..bd85cb37ca4b 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -624,7 +624,7 @@ static void ad5933_work(struct work_struct *work)
 		int scan_count = bitmap_weight(indio_dev->active_scan_mask,
 					       iio_get_masklength(indio_dev));
 		ret = ad5933_i2c_read(st->client,
-				      test_bit(1, indio_dev->active_scan_mask) ?
+				      test_bit(0, indio_dev->active_scan_mask) ?
 				      AD5933_REG_REAL_DATA : AD5933_REG_IMAG_DATA,
 				      scan_count * 2, (u8 *)buf);
 		if (ret)
-- 
2.56.1

