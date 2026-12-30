Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620292;
	b=arPBjboYvg8t1Z7hWs1THppXnXb+HuyhPNF6EwtpGQ4botUoez2d23zGwYBiyXPT0rD8
	 iZko7lCtLSiD287vClLztf7iKVCGqXHo5JZKs1wTSsha+NBCvW8+9Jzp0ddwZBwowDqs5
	 ngLOITNYrBA2jamjbgGZeAB2fCcB/jgHcKzKadJaDkAXrruoomWvJkGNKEpx9a+SzHx6l
	 KRjFmUGKAqDWihhGepTx5r40ZkukV4ouEfg+hiQkyPpHTDZh/ON8fO1w0p+n7Ho7od3Zj
	 xMq5irySiLob7v94AWW34I6hzu7iZkN1NNN729VT0oAIrxHHNOvVnujxEMgQn2m74WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620292;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XTNZygEL3NRt7Oieyrtms6uLyNU7O+HEQsUSWXr2fqI=;
	b=1I8rMnbIuolkMJvMDV297VCS5reqMWBE0dsOdnUxAZMYbHarrRFddlJjum/IjK/Uiebk
	 q8kzOmmLJg03vfIDTgycMvFg20RrkAOhV3DA3bNLyM2p9in8scLdS1VN7/JjZP9hzbUdK
	 CPtQPcHTDThWRwSH/1DlnrnG9SmA3eqKkp1mZVw+na7Tq4Ay/BTlYgOWsAtCk7XwHhvdT
	 0gzea6eKRVGUNTlKSKbSr/AOo0glIMmP2FFHcKuPGgmPLUWdzWSycWXiARyPQR9xuOdAg
	 rcno1QyGNs+FZ1epeVLoNDvX8lk5zkblQktPht+8h55HebfDm7FlWPEEPCalXryJ1gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3JSnwJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE22D606A69B;
	Wed, 30 Dec 2026 08:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3JSnwJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BD9B1F008B4;
	Wed, 30 Dec 2026 08:44:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620292;
	bh=XTNZygEL3NRt7Oieyrtms6uLyNU7O+HEQsUSWXr2fqI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=m3JSnwJLCwRWUUt2i4lTPNMqo3meGDjD/M4+3/oUtRRBy3GXRpD53/yQ0jF0zUvzR
	 CLQPNu1Fz/9xt+L37+AIEKG5ztnC/egKeMcI30gnKLeujITGXZc0BdkR6dJXISUo3y
	 FtT8GAoITdd+n/+8sdMyamiAQKYuZ65MQRPLCA2qz09HgoVKaxBFJOCZC12cPVxwvi
	 38DMrVNhxd3WCYrUpVb45Nnsv8aDlSJCMC5IbO61ji/HKEQRxQhhueN5FY2sKMqQVd
	 CRoWcfxPApTFVUeg6v5tWuy7VQVMD671gb5K1U01nbJAbemNPq6wdCmVFs4S3jmz7a
	 KBuopN72OG8MQ==
Message-ID: <ff1bcaa7-3d5d-4380-b59b-68df6b4456c7@kernel.org>
Date: Wed, 30 Dec 2026 09:44:53 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v5 2/3] iio: adc: add NXP PCF8591 driver
To: 3514767322@qq.com, Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor.dooley@microchip.com>, Guenter Roeck
 <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>,
 Maxwell Doose <maxwell@maxwelld.cc>
References: <20261230-iio-pcf8591-v1-v5-0-e28a37bc427b@qq.com>
 <20261230-iio-pcf8591-v1-v5-2-e28a37bc427b@qq.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261230-iio-pcf8591-v1-v5-2-e28a37bc427b@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-Dec-26 3:38, Miao Tianzhong via B4 Relay wrote:
> From: Miao Tianzhong <3514767322@qq.com>
> 
> The PCF8591 is currently supported by the hwmon driver, although it is
> an A/D converter with a single D/A output. Add an IIO driver for it, so
> that the support can move to the IIO subsystem.
> 
> The driver is based on the old hwmon driver, which is referenced in the
> file header together with its copyright.
> 
> The driver exposes all input configurations as channels: the four
> single-ended inputs and the differential pairs AIN0-AIN1, AIN0-AIN3,
> AIN1-AIN3 and AIN2-AIN3. The analog output is exposed as an output
> voltage channel; its powerdown state is available as an attribute.
> 
> The reference voltage is taken from vref-supply; if it is not available
> (for example when the device is instantiated from sysfs), only raw
> values are exposed. The vdd supply is required and enabled before the
> optional external clock input.
> 
> The module is named pcf8591-adc so that it does not conflict with the
> existing hwmon module, which is marked as deprecated in a following
> patch.
> 
> Signed-off-by: Miao Tianzhong <3514767322@qq.com>
> ---

I think this is ready for applying.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts
