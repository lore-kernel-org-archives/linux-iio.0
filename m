Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000224;
	b=u1DVUg2t+TuPNdgjlIRhHQumOAie5hQjlpqhyeatUhCqdIDAyWTm7zHfDdUvfeSJifzw
	 VgvBFXXLxWgeYjATsHRxurij25awToWV2YttFnAKOiEAnrgHNtSwekEKzC0IvNmubWX9B
	 g6JjupXcKFuIod+jSRSMqFMwObU/wgo0Zvx9QL6evkalC8ZC21v8H7amJnobJ63bxpBD8
	 KblosRv4/uMTGRwShM+XbVGpzId+Ux1qKKixKZyQaMzOrUsEHb0vAhQY5ycTflxuSCh+U
	 Ornk7oNbTUKkRBfC1f3UmXVoGzrn2smJMluTiXiSM4jIK8diUH34Min0f+Tp8c0ok/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000224;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:MIME-Version:X-Mailer:Content-Type:
	 Content-Transfer-Encoding;
	bh=J4ctQOO82Vea8qABbhIc17J6Qgy2pEx6hHmsSrK/Roo=;
	b=YQQB44iextFrl8PQA+i8Wvkl2FmbwleIcUtUP9a+h+xJ84P+/ZffUxMUPD+4m/obLL3Z
	 wVHQsKG3SK5IJPry1br5M7EYZ175Iawi4Cm98QdfAgTDrULpUVrSddOUZHhfMsVwNKO9F
	 GQbx6ZAVnKC8fJPfd9j0Jfr0gsjaYWVZQdnLzIBGZ2p2H2p9AB5J19n+fxIBquq81azwG
	 MvOXbbXVA8uq1vgrni+edpeilk8TdQZ0GpRVoRPdknkKiawV7fhTPf7VRJY5IRNCQMIZc
	 UTvaXQZ+lnfhs/g+awQ+aiguujFxJCJVx/7OgsVNwSOzbhZblJ/UJa6z9oU4U+uuytQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jZm+UGqC;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE8C606A31D;
	Fri, 11 Dec 2026 14:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDE8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jZm+UGqC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797000205; bh=J4ctQOO82Vea8qABbhIc17J6Qgy2pEx6hHmsSrK/Roo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jZm+UGqCvx8BJDAyTKay29epru2ZsLNBuwfN/KZkDVO0FTtMeljC1MuVzoviXPxjT
	 ume87wymK3sx4L8tWWAYwVfUbjKlKTgVEWgJnXPAFH3D+j2ML4GKDs2tPEMLrZhMJA
	 Yi9ib5BJKPe/uwbekBLz/5sRrbzQKPsHn51kZ2iE=
Received: from archlinux.localdomain ([115.205.249.148])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id AD62E88F; Fri, 11 Dec 2026 22:43:22 +0800
X-QQ-mid: xmsmtpt1797000202td9g40qoq
Message-ID: <tencent_D344E036C731354F4FD0FBB8B08E7F0BC907@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5NYuhHuuyPL+tVoMjsNrX6AVZexf5btd7/sUDR/a0uIpn3XGZaw
	 W2XD95WDu+fxUq96mrPbyaSDElvJ1+f3iS8caipCy0S/ivmFiTdlfS8KneKgXEShdovhO4DdtVYt
	 KqIwweySMx4BKaKybiewfQjiMcbQmL7iS0cHr0FCRfpfGPaIb8Pi+4SmXN5BNMIpzfrWZheU977Q
	 Y1U081PHJ0Khe9PhJo36Dzoaps/RttsBdIJD0Kx6XdF3GV7zNI5elocm7CV+6X/NcDWkrMr+tG/a
	 GOL+uAl+8SvaNk5S+Df6BmRrjlXRz8QSb5bnB5kPMEEX9a9lrptlcyNUoH7hQyQft1rlRbdSAi5o
	 zK3qDPAWVwkHA4bVuxltJUX8HVW1XokPwRu29/6qmfycGcVCLSvPUwdJz5ZQetg9IIrWC0UIoRFY
	 529rLT4g3xdMbVO+tqL9jrL7/5HtpLBFRIZh4VSSURFrP/zsyD3niRRtS+XaQI0tS/LLEYnWmFLm
	 4B75e5hRtoj+FaHcBqyMGgXK0811wC5/vOTX6YdQGVb7vE0HUyCJH/cNHZj/cPGKc1UibTDtyseS
	 4F6PxRg3l4TniIIECgyWPH883nwsfrLIq2Ex+OkZxUJT6bkNPJ8p7u/78kruPrOHYdZd9/FXggZ4
	 oyyCAL0Ab4w7XPvTxHwDoL8b0rVwekp+gWtsPXU5mF23YvMH44hifCMAB8/Q+H0veZulKm1zkuNT
	 U19U2TXNwnAUFINaYZXS/mT0julajXYTF4Ko7+KdV/5Qhd92TWH98T7WxxwdBOpr6OqKTI19sW/X
	 Zbco+GnQnzVzjfrnLRV2lRF+EWxvOJAqaXKvKZor7+klw7fPeOEN9mV7AAgXZ3t+WRVM1FfLlvKM
	 zsolNjDKV8xtdLWP60A1dgCJbw0M/Swmpyzz0VfdA/utDO8MF1+JMumlXoWxtOlxjcgx088tnQ3M
	 HT/rdDLayUlqDppkt7/pltVWiX9JZDU4LrnZlnzyLdX7jlNIYYtttaIFtEiqn2nBJBEK0bFwfUx0
	 q6RIblVv3pnfOk13wfg88FfCFTjGks8Ry00TsReMSjam+2GXWjompzwJYFgpHjtW3toTpliA==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Miao Tianzhong <3514767322@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Maxwell Doose <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>,
 Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, Aurelien Jarno <aurelien@aurel32.net>,
 linux-kernel@vger.kernel.org, Miao Tianzhong <3514767322@qq.com>
Subject: Re: [PATCH 2/2] iio: adc: add NXP PCF8591 driver
Date: Fri, 11 Dec 2026 22:44:12 +0800
X-OQ-MSGID: <179700025274.485.18241968082532312137@qq.com>
In-Reply-To: <67692b1f-2dbb-48ba-af2c-78890abf157b@roeck-us.net>
References: <20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com>
 <20261211-iio-pcf8591-v1-v1-2-916dc73e6190@qq.com>
 <bf3a5f90-cf3a-4808-a649-a0739b49356d@kernel.org>
 <DNHX28NG7AG9.221N6RRJAH8X6@maxwelld.cc>
 <67692b1f-2dbb-48ba-af2c-78890abf157b@roeck-us.net>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: send_mail.py
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Hi Guenter,

On Fri, Dec 11, 2026 at 06:26:37AM -0800, Guenter Roeck wrote:
> The common approach here is to refer to the old driver in the
> header of the new driver, using something like
>
> * Based on drivers/hwmon/pcf8591.c:
> * Copyright (C) 2001-2004 Aurelien Jarno <aurelien@aurel32.net>
>
> That retains the copyright without claiming authorship.

Thanks, that is already what the driver does, so I will keep that
reference in the header and drop the MODULE_AUTHOR() entry for Aurelien.
I did not work with him on these patches, so no Co-developed-by or
Signed-off-by is applicable.

For the Kconfig conflict, I will add a patch which makes
SENSORS_PCF8591 depend on !PCF8591_ADC, and note the deprecation in the
hwmon Kconfig help and in Documentation/hwmon/pcf8591.rst, as you
suggested.

I will send a v2 with these changes and the other review comments
addressed.

Thanks,
Miao Tianzhong

