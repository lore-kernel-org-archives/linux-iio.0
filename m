Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904067;
	b=Vk5lHcJGQSieY7nm7zbTtHLsIjtSU6c9wiP7aKGMUiQ/5C0ABavWOYH99xJdTxv84R8+
	 nOwsHIy62vsaWM4Jqpm9Da7fikC7ZKjCbCRtBIFdb66iRQVlJghz8Vel4BAirxktFjSIF
	 YvYUzWcs/UgqGQdRrN6KnMjFsdeOUBCFkKLQPf6Pnpnmkt3tkoQVki4bEK2VeZMxvfXVc
	 F2Y9vUdHptEp4RwL6gyqUcwDM8fbEcFy4ULeDtP0ODE8GjnALlRskoehszIPgzl+Zr63a
	 GrgwCSpoaK8tnO9895dQZWjp+6PyWu20PqTM8Q58QO1zyZ48mWViXROLcrINS8boaGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904067;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:MIME-Version:X-Mailer:Content-Type:
	 Content-Transfer-Encoding;
	bh=QQ/mxDqiMwoCofkg81kS4idYRdRFHpc3Cg1EePzI6LQ=;
	b=RyEV9ZX+oH4I7rkfEz1W6gnPnBjjeKVxoKdEq5VraMgkPMcUl4ZJW6161vtfFwuOeW6z
	 NMYXXgJ5Z7gSN9QflEx56DTHdk6GdhTBs9zgDwuat4lYlNNYWTRszOlKdZBRXgZ1vXQpR
	 u2IYZF5mbrXfy84wCYHqikfnloJIY9FF2wOBcag0jiharlU56CNXjx7pPIDHfYze/ZLds
	 JlKW/pdaG5ZizQIgtSjr1iGW296n9cbC3z2G5Nu/XnUmUC0vr1ukXNGDpXGR8Y6AKMDwH
	 le3m3mo/zBYWlamGK/+omVJ85y9R2g+ALwcaCR3wDHTYlEgNfS4DK7giv4Qg/mXN+bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="FL/Xefxx";
	arc=none smtp.remote-ip=43.163.128.53
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA742606A334;
	Tue, 22 Dec 2026 01:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA742606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=FL/Xefxx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797904056; bh=QQ/mxDqiMwoCofkg81kS4idYRdRFHpc3Cg1EePzI6LQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FL/XefxxIyX2obKWizz3jA+wCVOill04a8IALr2dF27fRQtqJFhpAWygb9iPRZ9hM
	 Wtqv1OAgxSzzNtlUw8m57xCx8hkpvPtTOmudb0Y9+Z7LFi7HkKOkKotNRgkDQ7m0fj
	 a1krh9xdqAlsncEhNzy4YQHtVZjEcCVkc4Hvdu8Y=
Received: from archlinux.localdomain ([220.189.230.34])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id BE1BEEC5; Tue, 22 Dec 2026 09:47:33 +0800
X-QQ-mid: xmsmtpt1797904053tg9d1owdm
Message-ID: <tencent_53A6002739D6A8C17BAEDC0B850DFF6B4A0A@qq.com>
X-QQ-XMAILINFO: NPa98HB0c72Ns17JdsjFYCg+A7EMCkueJwdgq1uNllC3s+8j5DoKnZy06EelLY
	 e5pgzKGQosfg8n4Y1DXhOCJzU3ycW4xjGuKCYxX0xTAK1274onitjekK4atofYOxc71aH8GMOag7
	 nGnp4aaCto4xBZtlX6/gZYzykgsD+b1GzgOIA6EzDsl2A0MqPXf/AMUhdThWvJK7UDpoPpxw1B8h
	 l9hqyisaX29EN3VqRLGnsXLMUim904mSySij4rM4vRWng2hn2MNF1PiqlF7UTYR1K8eboGGujTIp
	 iXClOxr/q/P2CT1ujZ8VvpS/OeUnbEz59sk0IH2qq1E8eiiUCbBOjCwsrPKIuSMU1nAzLqXkfuza
	 5CRgCedjRD24WE6xWupV2i6rKVMdxaQfbqusbqxOUUxAh5pPI2FzefG7xSAV06XgMJMGs1AuCxNH
	 C1RZX/QkZByClVEm3yXSO1GvmiKIFiJ/F/O/LQJhTrDjqSk9+IXeY+fQE/l1lYsTTW3v8WAPTLgp
	 vZtFzF5Y/ziBabC1/rrTJNQderwRYJt5de0Nmv6lLTRlTRywvNl4F/8fY+WF+aEod9GMUZ4TGp3S
	 Tr6AzkUkPJwnhdzUDTavOL64bMAw2vah+wL0Hc/A8g6HLrT3OJP0Bbcu/pr1Y/WAGkK+My10zGMD
	 WYLfiir6Zht36G6NZsFk1Z5vdekbQnnIWRuaSR6J+yjePs38dWm7PeE5o7o7X3BxTW90PYHWrBBH
	 +scteK256sBu2q6JHeKggcmEBRUTRRUcyKZkMezJbFeXXiIS86Dy6skdph8ub4Gq4kk9jQUSBp5g
	 MtwGIMswV83xuyttIAC2mhkA/U8Ms8KpZT0PFF0tqzgeLrAgApD/SXPP83jEoLxWZ+UcudiTpUkj
	 h+MZyNnSWEwW1mu/xTgQ32KHcpDVcMJuFZGQ0/36tuT/Nuf+HEWqoTF0r9/fCKBU7tIOMxEdPgrh
	 AB/z8KE16TnYt0sdowpiQ4JIpJUDu9Mw0dIczx6S71bC35DkPuoRzhvV4FFmE7DOmTMP/wRFWUWd
	 iG9sKH804TQwkkOXFJ/J3sY07JNCwqK4iuFGVdt2xTIYa5UygCnGWV+6gsDZk=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Miao Tianzhong <3514767322@qq.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Conor Dooley <conor.dooley@microchip.com>, Guenter Roeck <linux@roeck-us.net>,
 Aurelien Jarno <aurelien@aurel32.net>, Maxwell Doose <maxwell@maxwelld.cc>,
 Joshua Crofts <crofts@kernel.org>, Miao Tianzhong <3514767322@qq.com>
Subject: Re: [PATCH v4 0/3] iio: adc: add NXP PCF8591 driver
Date: Tue, 22 Dec 2026 09:47:44 +0800
X-OQ-MSGID: <179790406447.6824.3824011329491426249@qq.com>
In-Reply-To: <20261220131042.5773d4e4@jic23-hlaptop>
References: <20261220-iio-pcf8591-v1-v4-0-5be1c0a301c9@qq.com>
 <20261220131042.5773d4e4@jic23-hlaptop>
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

Thanks for the review. The PCF8591 does not require the external clock to
be present before VDD; the safer order is to enable VDD first and the
optional clock afterwards, so the clock is not driven into an unpowered
input. I reordered the probe accordingly and will send v5 as a follow-up.
With devres the clock is also disabled before the supply on teardown.

I left the control byte ASCII art as it is for now, since it is not needed
for this fix; I can turn it into a define and drop the drawing as a
separate follow-up if you prefer.

Thanks,
Miao

