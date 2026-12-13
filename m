Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193786;
	b=Y0UE/V2gqkAJbj1gG80AWDf5I/UnI4/Q2KvrrKeNqhLxqtZpMJVxnX+ypX4P5rOF5m1v
	 1NlKVGD9Fqh2WuRxJFAsiziJlU9+Yf4pAVyj7HZpqMs3gSp0IvbwCZ0yjkvOdboJsAyyx
	 oUdbQgdYg1q7V+JcIoMHHX0Kq9eBEXMTR3E2Ka8ORHkGvNrZSZb8Zl1dV8ClQnvcWF/wC
	 2fh4MfJVs9keRF5XPGrCEaBj/wXQa2MfCWH2nIE/BNvVotkS17HWkzycjkEWpkt4jZqyy
	 GxoWHhJXDSHLUentta5DghDSRnrYkJhycSCOG3sL3d3/Ot1uRJyxPInBaQivea+bDOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193786;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pikamvMC948E3Q0dArDW/TW/Em0HK/67Q4ahbThtO9A=;
	b=GZ5WpJUNLev0F2XLFNMlpFyGmmz8zwK/OC3lYSW+0cTp3P+vZv2eDiUM78EfptrY02zZ
	 1B4a6OoCP5vHKoYzf9dqM/bTVIwM+LMaCIsMm6ZllJFpqjLlO3KqVnCLTNjOHu9Cxa1g2
	 h7Rd9itpkLIZHQU7lv7H525wsqUs4nqDai7SSKeewT4MKNt5zr0skoeWQIX/M7YFwJI5K
	 RIurMLDrFE739P5BPBUnjV3ejmEXMTcyB9NEUMOhAjQXHHlWeDTWk1+ug6o6FWCIywvt2
	 LHZYLLJcn3uZx4RAlUcoQjnSHZJi1Ifb1bsrsi9P6fKz81nIQW+tU6zvVeMf4IR3ueQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wa7WxQMG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A42606A31D;
	Sun, 13 Dec 2026 20:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wa7WxQMG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D366F1F00936;
	Sun, 13 Dec 2026 20:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193786;
	bh=pikamvMC948E3Q0dArDW/TW/Em0HK/67Q4ahbThtO9A=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Wa7WxQMGy8KjbNqFZtJirmrJypUqdEn/MhLDmWeTYnBDDdav6TFMMo9prVY6G0SrL
	 hr18cijPa6FLiUYvcgDJHmQl9SM4bhOc5QDVCtGetStJFZjPVRnuxBtJu3DHqSICsq
	 bP4iJf6lwv8TDRDjl5rwrdbi4FHr9Bl7kjxmtpd0OXDUpfIjpf5ASmJ+DACCmTasp6
	 2P5I6+woEaUyL2yKXe5Pbsf0CiZrcvzCmww0n5NEgHLoU3mhhWiUlaZFmeiC97NV8i
	 URjPJyc9QtuvgQ2jVCqZfxyJnZuIZ/WgniF0HIU5owwV2L7LI1/6bNaYHzNbyJgNRy
	 732m4OR5raFgQ==
Date: Sun, 13 Dec 2026 20:29:10 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Cc: shyckless@gmail.com, sozdayvek@gmail.com, dlechner@baylibre.com,
 andy@kernel.org, nuno.sa@analog.com, linux-kernel@vger.kernel.org,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH 0/2] iio: light: Disable runtime PM if
 iio_device_register() fails
Message-ID: <20261213202910.1d6dc4ae@jic23-hlaptop>
In-Reply-To: <20261210-iio-light-rpm-v1-0-db850400d4e0@gmail.com>
References: <20261210-iio-light-rpm-v1-0-db850400d4e0@gmail.com>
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

On Thu, 10 Dec 2026 12:42:39 +0000
Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org> wrote:

> isl29028 and us5182d enable runtime PM and then register the IIO
> device. If the registration fails, probe returns with runtime PM still
> enabled, which can cause an unbalanced pm_runtime_enable() warning or
> make a subsequent probe fail. Both patches disable it again, like the
> remove() callbacks do.
> 
> Stepan Ionichev previously proposed converting these drivers to
> devm_pm_runtime_enable() to fix the same probe error paths [1][2].
> Jonathan asked for more work there to avoid mixing devm and goto based
> cleanup, and there has been no new version since. This series keeps the existing manual runtime PM
> management and only adds the missing cleanup on registration failure.
> 
> [1] https://lore.kernel.org/all/184ef63b17643278dde6b9c15a9d6d1defd9d7c1.1780050609.git.sozdayvek@gmail.com/
> [2] https://lore.kernel.org/all/ba9abb34df8a0b16015817c44bd4a22d53d2c065.1780051096.git.sozdayvek@gmail.com/
> 
> Found with a static analysis tool and checked by hand. Compile tested
> on x86_64 (W=1); I don't have the hardware.

Longer term I'd like someone to take a look at whether a full devm conversion
is sensible, but it is a bit fiddly in both these drivers, so let's
take this now. Applied to the fixes-togreg branch of iio.git.
Thanks,

Jonathan

> 
> ---
> Suyuan Wang (2):
>       iio: light: isl29028: Disable runtime PM if iio_device_register() fails
>       iio: light: us5182d: Disable runtime PM if iio_device_register() fails
> 
>  drivers/iio/light/isl29028.c | 1 +
>  drivers/iio/light/us5182d.c  | 5 ++++-
>  2 files changed, 5 insertions(+), 1 deletion(-)
> 
> 

