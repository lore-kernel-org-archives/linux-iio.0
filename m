Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653614;
	b=Loz8Y5TNnv78ensgJ5zO5Ui4AhwwQ0W+RhPFrKRbeJaONnFW/bwLdiW3XSNovQgsRZwb
	 cl0t9MJ7OJc7LTvjVo2nvhQhO2VxBwVUhLmTo3ovyaVp6xrGUnaFgAKlkS8gjJo9LiluX
	 yUSoGdcDkr4dEKRxp8Nymmt3dpbv0yWYuXc/WnsQVNqiQI2XWkGqeolFLuDQ8XgOPynD9
	 4lEiZWxiLrTSQA75RS2Hf3nEyksJbBaA8ORdpq9LX9iMhcJdSIefQUU3SSP3xgOmOtpl8
	 Y8qJkszsLPLOrNCLFxRihdxYzveX/lb9OMRZ/8X+63UETjx7PIIIjaHxMAEb43ZdAHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653614;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UwXTT808ChLi8KYpoFd8SIZGJjbOJJwymZMg5JsgplU=;
	b=Zv+d3vWyRZuotDQzRCYdqgj2ma0OZe8nDn/+w1ebcQdkbfdoxmkto1uQI/gqDPvHLme9
	 hqvL015sqIRUkcjvYuZeR9n0vDU2hdfz5B8VQ2oNvSevWHHRrHtEZ3ucTWDioJYtiylFI
	 UG/FZUdAhPRZqP8yrCA49lTlBh9TK+Q+wbjp7a1Y6PZ4pBTSgE2F8rzWjsigcjE0cIv0s
	 AAKzRLARjwCLRE793XwpfjbwaWwQYu2sdQn6MDH/sKwgmLPHgdNhTZrz057IaOsRqHT1Y
	 pqzBTHyBrfJXs1vQ9d1dj1XMRwVsbka38zw19QmYtXFGaX8A0iApY6QTD1o5ylReVdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="anG3F/c/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340D7606A31D;
	Mon,  7 Dec 2026 14:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anG3F/c/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73FEC1F00936;
	Mon,  7 Dec 2026 14:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653613;
	bh=UwXTT808ChLi8KYpoFd8SIZGJjbOJJwymZMg5JsgplU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=anG3F/c/kyLnaK6rpYvAW0+wVA3POtKtQAZRxJ0rcGBMQawHvnFu2N7Z8yNmEjxOD
	 E2wxLq1CMn13DDSlDZN94PelZCCc1n8/co0hnlEiRBGbUJYHYweBqAqAIaAkA1XQdk
	 6G4fKBIhNHp9w5I/wTK/cgQ6GiNVKvKpW2CIcGWctxpIvNj+Qlg9B/wq9d3jNJan9u
	 3Sb4yYoBsajM/ZgK4AVuKmT8wwOTNoSgtHdjyYCtR4MadM+yCRi+uuSrXvUJkLRqUA
	 SIStsIh84F7gQBjPKAS0jG2R9KQ5QvZFg0shdNBOthSIuDeJNaTgt1pHIiPSNhKVvT
	 kaITTWscXg+8g==
Message-ID: <ba1dcafa-9675-4125-8692-2908effcdc57@kernel.org>
Date: Mon, 7 Dec 2026 15:26:48 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH 5/6] Documentation: ABI: testing: add ICT-1531x sysfs
 attribute for magnetic reset
To: aurelie.fontaine@tdk.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
 <20261207-iio-mag-ict1531x-v1-5-e64942d73e49@tdk.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261207-iio-mag-ict1531x-v1-5-e64942d73e49@tdk.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 07-Dec-26 15:17, Aurelie Fontaine via B4 Relay wrote:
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
Pretty old kernel version... this should probably be 7.6 given it's almost
the end of the cycle.

-- 
Kind regards,
Joshua Crofts

