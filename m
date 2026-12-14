Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211367;
	b=xxjqtIlKqqwU7paCiz+pDgKTLVwpDySqfTvU1nN9DlR00xOtlLHLTIH1lSYaFM7Pj3eY
	 A/kgoGtFZBrPGQMu96h4cjuqjZ+YoKC3Oz/L+Wikti4s03PpqXuomUvk9t6TY9oHdf1I/
	 YWCAXJOr9f0gmI9SsGGs+IvLbGrrQ5aSIqlTAZ4gATJyf9jmBKLa0PJTPHVfFOtL6Vg3U
	 ENYCteqEKgBOeZ3n280H38AhjAtokpdoSbCWbYolEWlO7eOc0ME8v8oza0FUxmXIMl2Q6
	 TYx4UKk+UZfTdsag9vGkSYFNDgb1UZ2lGQc4/TtXhe3td7DRDH4J8vM+XsT9Ck9bcFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211367;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:MIME-Version:X-Mailer:Content-Type:
	 Content-Transfer-Encoding;
	bh=oAZLMO+94p+iSpUf+m9T/uEtV85YQ7UPukvjibYMemg=;
	b=P21jc52aghyFY4eqfe78RE4M92rRPeqhhGy3RUJ/7AAIO9KfEqPTrThEOjdIabJUSIJj
	 9ODUg9v3+W6y9MsTBlq+qbulhStYaeuxJqWn+22Eb1kdcusSGHg53zddWr1T/qCfdD38o
	 E6E/Tm2u4ybn+9niCIkqfeIqhYTM2VUg4IHZPkRW0/1aFwM6kjA0skKkHQrRd8lHk26Cb
	 9YQ05pDqCEKcvERHJxotUy8DjinlqqzmFt8I1wzo+71OScs8HaZZYMpUjOrWc7RWpfXZN
	 9Bd5Als2aq7i1Hup8+m0r9CfyT744vF6TBrtipcLJqWswlR1+ffEvLoT4HIw6mGu/xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=q9OVqujl;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863A0606A31D;
	Mon, 14 Dec 2026 01:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 863A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=q9OVqujl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797211362; bh=oAZLMO+94p+iSpUf+m9T/uEtV85YQ7UPukvjibYMemg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q9OVqujlGtNrxM4wLun6mMTQdlG52TTXygoKFv6W3SRHoImjmRlrGEixBqJ0Jt/Ff
	 H4vPRbZVeIutbbPksLxcNqZK69O7gYHSmn9+UX6WX/OG1CNzS3zKfCiqNHFogx4Iv6
	 YMFNP7O2jenBk6dINF04e2BqS2v5nc34oVvrvws8=
Received: from archlinux.localdomain ([220.189.230.34])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 5A884825; Mon, 14 Dec 2026 09:22:40 +0800
X-QQ-mid: xmsmtpt1797211360tllhgixua
Message-ID: <tencent_5E30E7FF24C93DE03DC7523559CFCFFBBB07@qq.com>
X-QQ-XMAILINFO: OQac6g2KrvnW4c9dNbfMmkr1jfvtx/g6v56qw8k9/7gzgZwTDPcUKNTVDBaCY9
	 TcrHFToZ+bgoLJWyA5nlF8GZqiMB9uFv78KaCqb9kWXw1QeMLoPVHyCWYTANaE7o5VEgmQBgjBvW
	 eCofxGW6oSHurN2sO8IX1mGhStf5TLmQvrPhqdJHYh7YKnuiYtprm0iZIuj/ML0xBVsQZT5+utIr
	 RFunoM8OOVr5mpCgzmoGOySxiG9xeDoEB1DzmKJNdbSZlUC74h4aiYygV56lz4+d2n+gYqDPfGf9
	 v51gOo+BrydXIrEmj1RZJlBNudGbprB6CwWurM90CR6GzdT4ZGm8UuA3UU6kceX29zV3hFKO53Cp
	 PDNRkCLDNJi5RF13WBtj3F83SurJMzqpG5Aplai0gkwz++PnQeKJQQs55cZa67M0d8v/Vc5bQaUu
	 h4nDdjSsT8yaO4g2P4a/FEZ/YZsfmHqN3sal5dKAkopOrssv9FwwwqnLe/P73RdN69D3E/ls1Th+
	 vdjODkBkOZQ6I3SCLYtS30gPAiS2iVspNhvhJ3/n8qKfXjkjPtgmY+ePjOKeGQkTowW0Fy81VckU
	 sxJfz/qXBvAoSChrI2O/XfkSdY6R9X5Fox7hjgEHOr7O0E6vVPBFPas610uJNb1QEVh2oRxQFHLn
	 +U0vMX+Ra/aCUtFimQwcWxz7fZNb2cEO63JNhCqnWRwEpqRoBienygOa0Rd8qLqaqcUPLSoiUpfI
	 V5EI234PCXRqqBlL6oyYS2nQ550t0MfOWFg3VNNdZcULp5YxP3bwCEaKvSgYYyjx0d34dbokQ2S7
	 lmsUlE/JV3nIBalTnCX1NV90DvTSy/tZsx40C8cNN6uHx+BH2eGbBE8vQjfCdad2ToBnQIYTt+7D
	 LzUtBnHjKkuM/5IA30p0EA7OxiB6v7nAlMYQCvMY4uD65u0Zl/36FAXjv5eJV47a3BkneI2rr6MM
	 aFilN8lgR+xd2ioPAiE6IDVKThf9vQnBU9K1UnEJzYtZrXhiJo4gjIrumcuA/eAkFayutifJR0Wu
	 EPwQ8/otXTlhAz2eiT2lohhKD2IoM=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Miao Tianzhong <3514767322@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
 linux-hwmon@vger.kernel.org, Miao Tianzhong <3514767322@qq.com>
Subject: Re: SHT15: move to IIO or keep in hwmon?
Date: Mon, 14 Dec 2026 09:23:33 +0800
X-OQ-MSGID: <179721141389.379.9162610099988526937@qq.com>
In-Reply-To: <8d8857ec-ca45-4fe3-a18b-f47ef83a80d9@roeck-us.net>
References: <tencent_AFC2E4FF51249F80FD1CBBD4CC3C55EFEB09@qq.com>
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

You are right, and I apologize for the incorrect statement in my
previous mail. hwmon does have humidity support (hwmon_humidity and the
hwmon_humidity_attributes), so there is no reason to move the SHT15
driver to IIO. I will keep it in hwmon and modernize it to
devm_hwmon_device_register_with_info() with HWMON_CHANNEL_INFO() for the
temperature and humidity channels.

Thanks for the correction,
Miao Tianzhong

