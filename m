Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956090;
	b=TNb9JSRaGcY4iCV6HiGqOtWd0k3zm2kDrm4DQslPwNzwUBe1ZjYsu4d4Mq0FBYfmRSOX
	 jSEz0Ngc+GuOEw/ip22gW0wxBNXuG5P38zshwWhtMlCp41B4Abc6umFVuQdn8oA6WjKKF
	 l/sUAbMD+qt4a+4Z2Zx75PeC6j8dUACQPs/CLfkx2SrotKKkRIl0GQ/doqIZ0S/a1JrXr
	 sm4+q5IPrhNFt+2O2GJG413EGt9tA4Izj0bW/DZmtAOGQwKuppW2Io6fLfJv7YpKBfY42
	 0XBDjSdz0AFeiCi79um5me10cMZChHqZ9zu7qhDvztANKJ9hixEJdy1RTvvbc+oeQ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956090;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:In-Reply-To:Subject:From:To:X-Mailer:
	 References;
	bh=68OLgqvk6extGiyDmn7a2hiFL4fxKZ0jU2j2XPje7Rg=;
	b=RzRcFE3EXr2s65Po+9ZiVH84zVj/wAJgV/7K2p4DfuYznGi8dLDPXgOiIG5oGfPVWeOG
	 gNIIzsevmy5RvJbubmTaTjFHgxUw5KM2sORszLb+bsR+RNHv53EsSRzO7JLy0Hz99P+Q9
	 irJVk8pKE/gfHS34kORUl0luBXv0ya7/U/QCJGnGjP6bCK7rIZbg3OU/nty7rEry0aQ02
	 3TkDtXOOqjrtgSjDbDKE20OFwi6Tl9Le+KzNMR05LF1LhOtmwnUeiU2Jh44JsSAGHnVhf
	 P+eaQ0KrlQB54ZJDMnHU0F1ZF6c8ccEq0C1hbPxCTeZtIyWd68QSIc8NwVyQrBxLgoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maxwelld.cc;
	spf=pass smtp.mailfrom=maxwelld.cc;
	dkim=pass header.d=maxwelld.cc header.i=@maxwelld.cc header.a=rsa-sha256 header.s=purelymail2 header.b=JNsFG15Z;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=wIDZoica;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A619606A32F
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 02:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A619606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maxwelld.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maxwelld.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maxwelld.cc header.i=@maxwelld.cc header.a=rsa-sha256 header.s=purelymail2 header.b=JNsFG15Z;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=wIDZoica
DKIM-Signature: a=rsa-sha256; b=JNsFG15ZWwFkKh/7tp22bP7HnuwGv+Nf3A5d1FJI3v0qeu8xg+fji9ATUO8yakLMIJhHbvhoiJ9kTDTsCuEE8ZjbzSH+7QmQ9pFQrcIhvfq0C7jXO6CA9rcIXBd9JiHlZHLBPWvTlM7xGr/I9geCkTswNuQ4nDVnJytSq3dnZDZN4CJs74E9U3uDEw3SgRcelYYJvmruYKRHVKH3p91yxY1zi60HFl76ixtoqDb+uMGhDaYRlB86D6eWAo3DL8bj0fon8p2x7wgrY1kw4/C5AkGEzv8fHGvDAhgdecoEJoIOItwT0B4qOXTLmm+PKRxAI9kcXo13zRSaO9j9kUJliA==; s=purelymail2; d=maxwelld.cc; v=1; bh=68OLgqvk6extGiyDmn7a2hiFL4fxKZ0jU2j2XPje7Rg=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=wIDZoicasVn8dUn32wE0opilHVyeHLbsYkvBJV91SPRp3W9OQu2FrWoydclhBFPjPtINXLaD7efP022RmyYp/2FBD+w35hOek4NqpQI5WrwEKxLFfYre3i4Z3r6xx87gUmGRQRC1g5oJFZqhPVfYVTLfLeL7uZzbtXVwlrgRWTqCYwzFuO5M9GZ5cKMBaDz12ni6A9o+HiMNWHOrA0kdTh4ViqwNK1Yr/x+xJW5NvQ/Rpaf4CUcZizqCjWNyQLol7l0ZworJEqE5oks+06Caia3K8fMVO2tjU7MQdVNq/jMDHgRwEjopMSV8HM6ylQybJ+yHbpLn7obEh4nU2S5xTg==; s=purelymail2; d=purelymail.com; v=1; bh=68OLgqvk6extGiyDmn7a2hiFL4fxKZ0jU2j2XPje7Rg=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 1013395:40550:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 812241777;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 11 Dec 2026 02:27:32 +0000 (UTC)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 20:27:31 -0600
Message-Id: <DNHJR9WACMLN.3M4CPHTUNQF8L@maxwelld.cc>
Cc: "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Aurelien
 Jarno" <aurelien@aurel32.net>, <linux-hwmon@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Jonathan
 Cameron" <jic23@kernel.org>, <linux-iio@vger.kernel.org>
In-Reply-To: <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
From: "Maxwell Doose" <maxwell@maxwelld.cc>
To: "Guenter Roeck" <linux@roeck-us.net>, "Miao Tianzhong"
 <3514767322@qq.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
 <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
 <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>

Hi Guenter,

On Thu Dec 10, 2026 at 11:04 AM CST
Guenter Roeck <linux@roeck-us.net> wrote:

> Hi,
>
> On Thu, Dec 10, 2026 at 08:24:21PM +0800, Miao Tianzhong wrote:
>> From: Miao Tianzhong <3514767322@qq.com>
>>=20
>> The pcf8591 driver registers its hwmon device with
>> hwmon_device_register() and creates the in*_input attributes by hand on
>> the i2c client device, so the attributes are not available in the
>> standard /sys/class/hwmon directory.
>>=20
>> Convert the driver to devm_hwmon_device_register_with_info(). The ADC
>> channels are described with HWMON_CHANNEL_INFO() and their attributes
>> are created by the hwmon core. is_visible() is used to keep the number
>> of exposed channels in sync with the input_mode module parameter. The
>> custom out0_enable and out0_output attributes are kept as an extra
>> attribute group on the hwmon device.
>>=20
>> While converting, check the return value of the initial control byte
>> write and of the SMBus helpers. A chip which does not answer now makes
>> probe fail instead of registering an unusable device.
>
> Do you have a hardware monitoring use case for this chip ? It is a pure
> A/D converter which should really reside in iio. The only reason for it
> to exist as hwmon driver is that the IIO subsystem did not exist when the
> driver was written.
>
> I would very much prefer a rewrite as IIO driver if that is possible,
> and declare the hwmon driver as deprecated / to be removed.
>
> Thanks,
> Guenter
>

I would be up for rewriting this for IIO. Anything to note about this
specific driver that might make this complicated?

Thanks,
Max
