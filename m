Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172276;
	b=OoBadXbk3UWG3LrjBzomvXw6guwfy0z1166ejy/+60S9x+IaMZ9VuBZagTY/mxx/VUVn
	 TrVLOFoRV0mkIfPYDXHJXWebOxyGLBSjxPsR7TujY9kbO9MTftasupJmhWCdjwkDdjWJf
	 nzWGwCE5EvtXHSUKz8yRy1ENFpDJ/N60yaIWhOSfmWtc79qvpaTiqp5hWZwmFzzoa1g5n
	 hxoljF/7lnfwJNTtdQ5TjGoNkMLstuKl8BBpZFr+7YKFS19AGHl8ByEi69vSCB4HQUzM0
	 /nrhQ0Eb0v0fvodHzzpPIN7SXlBLLFZ7SI2l3mNHUaVfuWojZwHkT3x6h4PAhYD0TcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172276;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 MIME-Version:X-Mailer:Content-Type:Content-Transfer-Encoding;
	bh=FWUmGMcEnSItC/tRg3JIXxzaVSJqy7GogT9ytdjQfIU=;
	b=kRA+xml0WohfGVLqPio726EE/vDjY2YBaF6H+tjCfFSGXo427mFO5K8na9w4T/ybmKG5
	 LC/C+9iO+ujyCkHz0YzXcOnixxWczEI+6Tj1+3WTMTehs8/iIrlMuWcU08ekLOKVkobY5
	 siqZlx3sNkJlNRJTbaiGW5An9sPJticP04IjXwAcApUAOvwxkcJdoHo3/DqGdGb3L3ysj
	 6/iMUhPzZ6biKRnKAUm7C+Daw4QJVJoevUHK886UcNLUS4cYPCMgoa6jVgXRpBOW7Iq4W
	 MTPalCkRBK5o5zdW5wtSht4KVK+ZhBC04L7HKYrJSFZ8AwRoRu56unNs+HQw7r5G7Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gybNUi4U;
	arc=none smtp.remote-ip=203.205.221.191
Received: from out203-205-221-191.mail.qq.com (out203-205-221-191.mail.qq.com [203.205.221.191])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5320606A31D;
	Sun, 13 Dec 2026 14:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5320606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gybNUi4U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797172271; bh=FWUmGMcEnSItC/tRg3JIXxzaVSJqy7GogT9ytdjQfIU=;
	h=From:To:Cc:Subject:Date;
	b=gybNUi4U0U9DrxnnFTI2Iio54R8jcQKDa6kFxThsrAC7byKJkdax1cPVyiUkZwJuV
	 JD1/USj5cBvb3CQUPo18AMSgP9CWzl212IYywvXsKk7uoEngfnUQ4n6I3ll2G/YzES
	 Wwf1MFtzk0TN5J1l/K2+iMRSYfzeKV7W/dRrqO80=
Received: from archlinux.localdomain ([115.205.249.148])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 7C91A443; Sun, 13 Dec 2026 22:31:09 +0800
X-QQ-mid: xmsmtpt1797172269tpkov8ee2
Message-ID: <tencent_AFC2E4FF51249F80FD1CBBD4CC3C55EFEB09@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJgumYPsf1iRSTC2ldgI7YUOPhO7tGDJ1Ptdo904R6nRUOaA+88h
	 pu6qqmuzRonJ9S4z4IEN7iOdjRngDSMnh393F5KYIxg6Td2QCU2aSX3vbKOvGswZMNJ6bwDEsfwG
	 149Sa0+I7uf0G/IyAw89MW27CYh0g4q1/S3pjsdqgHopAZB8SVyHGj7orcPlhSqr4QqqRUYpclHr
	 sRIlyHagNOp87MIBOSJqLMZZhGopc5FEon3PvrdQ4Q+fqUT3vZvj30/R8Ojt71TPaXLFAh4Fh94y
	 L2aen46ztTr1LThYEiuRn5HCC7PllYqc3SpRuVinXtL+d+K+/z4dJc8GU6EJnbZbjz+l/ZxhQbWE
	 2PW9U8QAr9D+/Mqk1O0gU+avcWTw+c3Vob2hELGUzTKItFOI1xSF4G/1GJPKpKIlpirzq09IGWtF
	 uFhT7MmL4W2PiFeTLMprzCUQiB0cMt4KWeT/AkwZUkMQ/9gU5d3Qg9CknKaOCWFeylgO7nYnyHD1
	 Tp+1ZZpvInr2mtqEE6YPBDAdVyiCr8apTHG9/XzRG/Ru9rFx+IPaOPyITLxokmmOw2CcOdDFLn5I
	 S1+Pe9PcQ2assAVTenKFU0aQzexzhGzIZ/HGvmjxVaE64rau01xdBJ0yH+YECOmCMao1avapW0Pr
	 YrNr8RU7kP1vAq2TfEEPsKN4WqbiiNoAxydLW9HPx4bmNnQjzjI6/0xyhS5Uf3VvNNkoPdLrda5i
	 2yjubN8uuxcHO1HOoeVy8la4cVJgLc+1FsoOX1q7v8FusFpOLIemQ03O+IoqrPWS5yi5R/89z263
	 7QhRk+bnqnXA2MtfGGfpGt0jzSCqohy9VBHCucy09B9qSYZjpC42ZMbHJepOUzItKA/bgrasZ5/1
	 k7zenhKX8rZ+c8v5ttTI+8Nc49ZuZ7fj6f19PmA5r5vCYjnTjVLrDmWLPmEqOQOvjyOXyr/J4+e2
	 JxnlSn0mA+Qero6y/19A192YcIHh8VR8DZ3x/X7hXkUxMN8SKIVEGsexTBP4PS12Qsc7VldV8+Pg
	 t+EalqQJUi47aaxHQ5nW/8Z/zB0z78FhE4GGynPcUJ8keyAX10
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Miao Tianzhong <3514767322@qq.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-hwmon@vger.kernel.org,
 Guenter Roeck <linux@roeck-us.net>, Miao Tianzhong <3514767322@qq.com>
Subject: SHT15: move to IIO or keep in hwmon?
Date: Sun, 13 Dec 2026 22:32:02 +0800
X-OQ-MSGID: <179717232246.241.6745231885757948032@qq.com>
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

Hi Jonathan,

I am planning to refresh a couple of older sensor drivers and would like
to ask about the preferred subsystem for the Sensirion SHT15
(drivers/hwmon/sht15.c).

The temperature-only drivers (e.g. DS1621, LM77) clearly belong in
hwmon, so I plan to keep them there. For the SHT15 I am less sure: the
chip provides both temperature and humidity, and hwmon has no humidity
class, so the driver exposes humidity through custom attributes. The
device is connected via a bit-banged two-wire interface (GPIO), not I2C.

Under the current subsystem split, would you prefer a refreshed SHT15
driver to move to IIO (drivers/iio/humidity/) with a proper DT binding,
or should it stay in hwmon and be converted to the modern hwmon API?

I can do either; I would just like to avoid a rewrite in the wrong
direction. If IIO is preferred, I would send it as a separate series.

Thanks,
Miao Tianzhong

