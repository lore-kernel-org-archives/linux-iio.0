Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696692;
	b=Fwuo0ynNHfsZHzZA+mAnpu8s6GVaGu4gjLVw03his1kx6H2KTGRhtWQRqH++9QG0Y3Am
	 1BPWl2F51NhjuyGEHEXCuGy1b94/ZiIVtM/3EUHPv9qWBeBgrhsz8xZtqh76W3t6hAPhC
	 QrqFGncAtTavHCU6826f4Ki3g1fAcwDux2t21YLTMpbSrTNhdMUarZ3737o9pYPGp2WHu
	 AaAuHoWZeYEwoh81SvQLu0VG+a+lz78fRkiFwFLL1xwLoi58vXsCUIiXfQXbZ3bN0iR/m
	 tOaAmYJKVwlAJGQzhpM8iS6l145sueqR/nKeV+5OeGiUhMuOqmiFYyDc+Ea80gu7OMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696692;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mmSVXaVQXHA6LU9UyQcHfCyuuoIM+poPDR7aYlJXKzY=;
	b=jiRHh4VwJ7b7xON7QH3R8Dc4UJYRdV/19zOY+tAeGRr+ojGBCYVlPyGJysGX4ckMM5w6
	 XHeKYMaQUKKzUaOYjhu7YOZcr4BPWX1A/gSo17D1ocflHnlOWGpkd20R/IGFhiH0qkE6p
	 q+DeUUS3kwG2L/g4jO3s3YB1xKsJpIJmtvA6drW+dqZ7I2ZVv/xzeM4QQ4RRWGyyIG8jQ
	 uVUxd/OfRlvuEQ00+Hevha2AQszvl6ylUxS19cv/i5Td2jbQ6BXgLD7bY9UuYhnrDFkQY
	 6WtfE+9oEOm8eNTJG4x4IYzUnFVTIe5Vj/pKd8Dpp16U9PzlbQrRIC/OpQyTlMkkloQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IL4vYxW7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20904606A31D;
	Tue,  8 Dec 2026 02:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IL4vYxW7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C1C81F00936;
	Tue,  8 Dec 2026 02:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696692;
	bh=mmSVXaVQXHA6LU9UyQcHfCyuuoIM+poPDR7aYlJXKzY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=IL4vYxW7ua4bsQGlkUzQ2cBRnLn2Onw56B1VzBVAybq9q+wUF1/roLgSpxHcBgPRG
	 4nagv7ArI6//JZvVNatCuwuCgkaZ40V4dlnlbNfHiFqYQ4LB3xPIQMJD3YgKrq2jNZ
	 wSFWIRLrFgA8ZM1UA5gJdNLCLr+UAhKtTUSx3YnieC7Rp17w/+VKYt/X0KLuo5eKmq
	 snZLjYdUS81YoJ62Jj7WVOMclSC9Fs1bGGZzhJaasL4mhqNOsdDNVwIBW4YXyIevVP
	 1j4sK4JF2/Y/OdxeGmjTtMDx2MFbCkFY6aI4adWR4iiHcj+7ILsrInB8gAOslMY5kZ
	 TtNEO5diFhSHw==
Date: Tue, 8 Dec 2026 02:24:48 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Aurelie Fontaine via B4 Relay
 <devnull+aurelie.fontaine.tdk.com@kernel.org>
Cc: aurelie.fontaine@tdk.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] Documentation: ABI: testing: add ICT-1531x sysfs
 attribute for magnetic reset
Message-ID: <20261208022448.2613abd9@jic23-hlaptop>
In-Reply-To: <20261207-iio-mag-ict1531x-v1-5-e64942d73e49@tdk.com>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
	<20261207-iio-mag-ict1531x-v1-5-e64942d73e49@tdk.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Mon, 07 Dec 2026 15:17:13 +0100
Aurelie Fontaine via B4 Relay <devnull+aurelie.fontaine.tdk.com@kernel.org> wrote:

> From: Aurelie Fontaine <aurelie.fontaine@tdk.com>
> 
> Add file documenting the TDK Invensense ICT-1531x non-standard api
> named magnetic_reset to trigger a magnetic reset of the sensor.
> 
> Signed-off-by: Aurelie Fontaine <aurelie.fontaine@tdk.com>
> ---
>  Documentation/ABI/testing/sysfs-bus-iio-ict1531x | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-iio-ict1531x b/Documentation/ABI/testing/sysfs-bus-iio-ict1531x
> new file mode 100644
> index 000000000000..d70d15d5e365
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-bus-iio-ict1531x
> @@ -0,0 +1,11 @@
> +What:		/sys/bus/iio/devices/iio:deviceX/magnetic_reset
> +KernelVersion:	6.18
> +Contact:	linux-iio@vger.kernel.org
> +Description:
> +		Magnetometer power mode. Setting this attribute will set the
> +		requested power mode to trigger a magnetic reset of the TMR
> +		sensor with a pulsed current.
> +		This mode should be used to get the output data which is
> +		within the datasheet's characteristics at power on and
> +		if FSR is exceeded. This mode should not be set over
> +		+/-1.2 mT in-situ environmental magnetic field.

This is a strange interface to expose to users. From a quick look at the
datasheet it must be used to recover from any situation where the field
norm exceeded 2.4 mT and then dropped back to normal operation. Can we
detect such a situation and do this in driver without asking the user
to 'know it happened'?  Similarly can we even approximately guard against the
mode being set when we are outside the expected range?  

What actually happens if that rule is broken and this is used when the field
is too high?  This feels like the sort of foot gun we don't expose
in sysfs.  I'm even doubtful about exposing this in debugfs.

> \ No newline at end of file
Fix this.
> 

