Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738808;
	b=mti7DLSONMk2/ILo42ESErL1mdiCczaucoiGsEFtDR5EZwriMqON+dWbAv1u0RkwOtZ6
	 ncITG02LrYj4cFkFSm7oubJ/f/LqCozGtHWL0rLQxkOKV+57xcEJxVkrIxiqa01lTzdSO
	 L7V6wMilo6L/S6bW5Yk9UcRUrrCz/W+uh0qvN0jERDR0OCunRFjm4T4R7drq3PLEUdEId
	 Q/uikugjD2zuhRGUzBVOQJdv73WkbyO69qjwkZcstgUCEYFdrMfLXCBh4S8yKGBjvLZc7
	 033IDr7w8OSC4/S3QOJB129e9q0zR/NohnWg1J9Yk4m8ta6cno7xrn1WQREngWIW7fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738808;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qfewvJSQK5bn5vIXiXaQhKdDPGLsTaSfzd9/lduFemE=;
	b=D9lsWCLqqa65doTEokmE2ooFyZT51U3AJJxJJ/5ZznHs2ck0v4E5/W29LL2ubD9s+xDL
	 +2wXcghy3h4YrKNDH09k7nzlo4E8opk/muNg+rH63mEz9K4b9nMUbgrkYRHyLIHp/C0Gl
	 kCpRXs4UrhxY4qZ25X7PMY7+95EnH3oXnRPMyJeXOG7oYbz2Vv9UhHWbIs1Re9NMG6kZJ
	 3mglYOqr5rnfeCJhxSXyRMJVkVXC+TdTcqDMoAxyOxmWW7Sk53xSb0WuuTSNDLTCuXFci
	 P96JXULx47IM3L9A6wlxMKJx2QFPV0K985O9mesRGob+crVLNOMr2v4FDrYTQD6oXqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmY9nZPw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84FE606A688;
	Thu, 31 Dec 2026 17:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmY9nZPw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 860221F000CA;
	Thu, 31 Dec 2026 17:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738807;
	bh=qfewvJSQK5bn5vIXiXaQhKdDPGLsTaSfzd9/lduFemE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jmY9nZPwf7NOovMb/zpCYw3KWlC8GOf01OZUGLydNBWo2p4rbvyQU73DSHDuS+Gko
	 c4A8vdOXKZpV+fbj7/qHS12BnaLFJ2DRqkq4j2tO6XlYMwe0EHaqB5exEfTsKp0Twl
	 juoo+tbX+GBjxg21DM8wQ6PW9+jn7RGko+K2rWrXKlHg51OTGwBRyKqI6Nu6g+JuHK
	 XttAsBwHNzy9Bp7V1P79ZOErQNK0ooA7fu2TSCO3NERnCSOJrJTdwWKhquJCMqx+fY
	 LK14aFJDis4lolpKkYJyifVu4VYuXgcymuVmd2kYobiXP2Fq/juUIObO7ARHmAnCXD
	 zgK1zkZsHre4g==
Date: Thu, 31 Dec 2026 17:39:58 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Cc: 3514767322@qq.com, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor.dooley@microchip.com>,
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>,
 Maxwell Doose <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/3] iio: adc: add NXP PCF8591 driver
Message-ID: <20261231173958.69d712bd@jic23-hlaptop>
In-Reply-To: <20261230-iio-pcf8591-v1-v5-0-e28a37bc427b@qq.com>
References: <20261230-iio-pcf8591-v1-v5-0-e28a37bc427b@qq.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 10:38:33 +0800
Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org> wrote:

> The NXP PCF8591 is an 8-bit A/D and D/A converter with four analog inputs
> (single-ended or differential), one analog output, VDD and VREF supplies,
> and an optional external clock input. It is currently supported by the
> hwmon driver; since it is primarily an A/D converter with a single D/A
> output, this series adds an IIO driver and devicetree binding and marks
> the hwmon driver as deprecated.
> 
> The chip is still used on embedded boards for simple analog sensors
> (thermistors, light sensors, potentiometers); its DAC output is useful
> for setpoints and control signals.
> 
> Patch 1 adds the binding, patch 2 the driver, and patch 3 deprecates the
> hwmon driver and makes it depend on PCF8591_ADC = n.
> 
> I tested the driver on an Orange Pi Zero 2 (Allwinner H616) with a
> PCF8591 on i2c3, including sysfs reads, DAC writes and a basic loopback
> check. Thanks to Aurelien Jarno for confirming the direction.
Applied to the testing branch of iio.git. I'll be rebasing that on rc1 sometime
next week and then it'll go out as togreg and be picked up by linux-next.

Thanks,

Jonathan
