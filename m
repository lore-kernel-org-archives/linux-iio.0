Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641372;
	b=aEJ8odQJNF7iu9Iuj450I5I6UtJrS4JPCs3UcvykLEEe9OPbWDkz+NCNyQX2dse6YUhP
	 2b/vGFDj1QMXMTFDJdtlxgjDyG42supU+Cd0Kp2jbWm5Ifky0xxMfoidheoSA1qgG4oAD
	 xJgNyxURWv49gNu8lB8eIaqbF33zaPcxwWgOtaD9/SLG65N90FKECYNKILTIQ/d/pf4Gu
	 IG0+xGbVsdLch4SX67nQ2H3XebwcKJXTkyBK+ebeB96EqIrbVt/EvBrFYULxSdPv8stq6
	 JV+VvUFlboGtuLiMhsiafrxrgtI3aGQ+XkthwiJMGdxiTkOnqcWYiI1oFPyduqDnJrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641372;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=y4pX6yxFKpgH/D8SYTkyrqVlHr9WFxg+ZctOZh7kvAk=;
	b=mf/DhNnJvdDAEmm2KtyFfzZ3KtOwA32qBv+zRbrQPSEIewLx/XhCR1318wRy0TxQkR1W
	 Vc8PnnXN7DeVkesKyZg6Ng1sQJqF2lyVrV7hmBU9RPqIPmlpFpm8iL+u9C/2WbWvieeev
	 RTs8316wzPbO1jg2x9D9SCqdFCwQxmlD9ih8MlP7hL7Bioyy5NJCHST/Yccvbno0KSZSb
	 IwC8VcCgP66vmG1frxvdTVQsLU6foCHQbZwZu+PPfPUv+D8K15NA3iaN7gwdxyNlrT4G8
	 SOidqwiU2AqhzZ1Q+g/qkQqb0+Y35PAX+IN0gOoe4RhMSHLmAZWo4luglyqpSrLh+Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAMUJV8c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7089C606A31F;
	Wed, 30 Dec 2026 14:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAMUJV8c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 671E41F000D9;
	Wed, 30 Dec 2026 14:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798641371;
	bh=y4pX6yxFKpgH/D8SYTkyrqVlHr9WFxg+ZctOZh7kvAk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gAMUJV8cBupK19gTQq92pqsqnqBlFRKpzg9GOB76T28lR8oCRaCNmX1tvfbZmK4Yo
	 2tmuMh+uD/tp84/QvYqYEJyg7yuTA5Q/SXzqNw5OaaF1CbzrD/YQhAYBw8T+/ixTia
	 ylODrfQV0HIHFpEie+xVfLlOtskKPZlewClJBzMIf9Bcnb1gpVP1ZNbXb3sxCATS6s
	 gaQ0HArcBKYFr8BTisCIkL1ts7ijRaxwVlPWdIhR4qMSRKsOVKSHa8KXiCAA8j/uBd
	 K6S7yUXe1ED4e2h1IqAF9bUEDS5y/3DrAhRg9CVSjPJvJwd3YG2I3b8a2IaM/yUGz+
	 OpsfHwc//RjDg==
Date: Wed, 30 Dec 2026 14:36:02 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org>
Cc: karpacho8@gmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Kaustabh Chakraborty <kauschluss@disroot.org>, Joshua Crofts
 <crofts@kernel.org>, linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] iio: accel: st_accel: Fix the LIS2DS12
Message-ID: <20261230143602.03b25a93@jic23-hlaptop>
In-Reply-To: <20261217-st-accel-lis2ds12-v2-0-ec9e5383b73c@gmail.com>
References: <20261217-st-accel-lis2ds12-v2-0-ec9e5383b73c@gmail.com>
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

On Thu, 17 Dec 2026 14:53:21 +0300
Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org> wrote:

> The LIS2DS12 support added in v6.11 does not work over SPI and reports
> a wrong scale over any bus. Found on a Samsung Galaxy A13 (SM-A137F),
> which has the LIS2DS12 on a bit-banged SPI bus (spi-gpio, mode 3):
> 
> 1. The entry sets multi_read_bit, which this chip does not have, so
>    every SPI read addresses the wrong register: "WhoAmI mismatch
>    (0xff)" at probe, and every channel reads -1.
> 
> 2. The entry writes the default axis enable bits, which on this chip
>    are FS0, HF_ODR and BDU in CTRL1: the range becomes +-16 g while
>    the driver reports the +-2 g scale.
> 
> With both, CTRL1 keeps FS = 00 and the phone lying flat reads z =
> 16424 counts, 9.82 m/s^2 at the reported scale of 0.000598 (before
> the second patch: 1960 counts, 1.17 m/s^2, with CTRL1 = 0x07).
> 
> On spi-gpio the very first transfer was also lost, for a reason in
> spi-gpio itself (SCK is not at its idle level when CS first goes
> active); that fix will be sent separately to the SPI list.
> 
> Tested over SPI only, in 4-wire mode. Over I2C the first patch changes
> nothing: the datasheet takes only the 7 low bits of the I2C sub-address
> as the register address, and auto-increment comes from IF_ADD_INC on
> both buses.
> 
> Datasheet: https://www.st.com/resource/en/datasheet/lis2ds12.pdf
> (SPI protocol in 6.2, I2C sub-address in 6.1.1, CTRL1 in 8.9)
> 
> These were tested on v7.3 with our tree for the phone; the series is
> rebased onto next-20261214, where it builds without new warnings with
> W=1 (arm64) and passes checkpatch --strict.
> 
> How these patches were made: the fixes come from my port of Linux to
> this phone, whose code Claude (an AI coding assistant by Anthropic)
> and I write together. I decided what to fix and how, and tested the
> fixes on the phone. The versions posted here are Claude's work: Claude
> brought them to upstream standards, rebased them onto linux-next,
> checked the facts against the LIS2DS12 datasheet and wrote these
> messages. I have read the code and I am responsible for them.
Maybe the 1st patch should have been split, but I don't care enough to ask
for a v3.

Applied to the fixes-togreg branch of iio.git.

thanks,

Jonathan

> 
> ---
> Changes in v2:
> - 1/2: keep CTRL2.IF_ADD_INC set in the 3-wire mode write to CTRL2,
>   which replaced the whole register (Sashiko, forwarded by Joshua
>   Crofts). On the phone CTRL2 reads 0x04 after reset; the 3-wire mode
>   itself is not tested, the phone's bus is 4-wire.
> - 2/2: add Joshua's Reviewed-by.
> - Link to v1: https://patch.msgid.link/20261215-st-accel-lis2ds12-v1-0-103b50e633f1@gmail.com
> 
> ---
> Karp Arabachyan (2):
>       iio: accel: st_accel: Fix register reads over SPI on the LIS2DS12
>       iio: accel: st_accel: Don't write axis enable bits on the LIS2DS12
> 
>  drivers/iio/accel/st_accel_core.c | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> ---
> base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
> change-id: 20261215-st-accel-lis2ds12-d37122775cc2
> 
> Best regards,
> --  
> Karp Arabachyan <karpacho8@gmail.com>
> 
> 

