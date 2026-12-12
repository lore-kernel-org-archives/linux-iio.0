Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115434;
	b=5rSn4oxX+2bK41s8cQhX2Be/PqCRAblIBfOFKl37Jkto/WrMAzMR1nLFlv8kxTtbvI+p
	 nN3ahePoZ1tluIdR6oT/lCocpA6Jw5LlW7swQb8tj/CUQN0YNm7UmguYUt4tD11R7IAlV
	 ela+1HmDyV6Wd4s8EWjDGX7ufaQe6LLaulA2EJhgPOOPcNRygXXjPlNLLfLU+Du4eAxqs
	 tSNfTAQH085zfFxSSRD/JHjlyJGpVjTZyAq91oGTMsFhOop/L1NdtHwNqddyrXA5PkvAh
	 8bvsOvSHrds9lKrJJhwKpj8rwMLLj09OGBYjIEnV5dRlKy7F1aw4IxEOhVFRWTpCiMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115434;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=obNAXeHZp8hgAuexrNQDBHByWNlxjpvkCplA9DzT/8Q=;
	b=Pa6wuFXW4IyZ+GpRkxRFM45uA7m0uq3Vzu5aq9oGLpwXugUdNCZT5U8TbyE4tEcCuxez
	 OroiC/RWL28Uk6v1He62LFXeiSTz7Kic2wfXDHCzmBmYqvUgHxSkphnrSm+zJwUALXDf9
	 LhxhBCI8j+Es0vKJUSDg3Ms+78jgxQACYHHsRFw6laH3waAnZxY3VefkTdGWArV+1wzaD
	 PO6ZkkoOYzi0d2fDNN+hW+TfT6tE1+4YZZlCPC8E6k85I5SWMXaUM0tqMCfCkdbVro6Z7
	 W1PVNDYo2sX8ZbVHJywTEP56iFkbBydSfOZpy33fzJFgWYH17J32gHLKZzdSGf+spJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGieE26X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA111606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 22:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGieE26X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B7171F00936;
	Sat, 12 Dec 2026 22:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115434;
	bh=obNAXeHZp8hgAuexrNQDBHByWNlxjpvkCplA9DzT/8Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=AGieE26X87bO84rFqEFeomLQav2/D8f8C3OMQq56feLe/SBHcTCyEkFf3ughW5fLR
	 /I/CDGf5fG6nE7HuGlVOxNlTOR8vYYk0d8EjJ/gOtVUkgLb4Jmzd+eem1dnfCWyFe+
	 q01mlP38z8NF/FJVyZmaol+dwZ9T2sqPDlWhfaVZrJjBXqfdXs+8UtJEeLexQL9/Tl
	 OgpBtXexH7rjmpTo9Hu31tG7wwjtq+ygQjU7F0tbVdo+v6BhUrzCXvUqG8619RtI6W
	 9kEn942oVMhXpm0fLivC/zjfRoopXl8KOqQ6+GXxfv+7AjHsBaGmXhuyFHd4pzWWWW
	 l/PyA/gxd6VNQ==
Date: Sat, 12 Dec 2026 22:43:50 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Carson White <carsonwhite060@gmail.com>
Cc: peda@lysator.liu.se, linux-iio@vger.kernel.org, dlechner@baylibre.com,
 nuno.sa@analog.com, andy@kernel.org, liambeguin@gmail.com
Subject: Re: [PATCH v2] iio: afe: rescale: Fix offsets for negative
 fixed-point scales
Message-ID: <20261212224350.30c6afde@jic23-hlaptop>
In-Reply-To: <CAMrKeeFGzOZnVgH6EvrBSFUgwcjNE6RYBHc2SCjAs=Sct2o9dA@mail.gmail.com>
References: <CAMrKeeFGzOZnVgH6EvrBSFUgwcjNE6RYBHc2SCjAs=Sct2o9dA@mail.gmail.com>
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

On Sun, 13 Dec 2026 00:28:15 +0900
Carson White <carsonwhite060@gmail.com> wrote:

> From: carson white <carsonwhite060@gmail.com>
> 
> For IIO_VAL_INT_PLUS_MICRO and IIO_VAL_INT_PLUS_NANO, a negative
> integer part sets the sign of the entire scale. For example,
> iio_str_to_fixpoint() encodes -1.5 as (-1, 500000) in micro units.
> 
> rescale_process_offset() adds the positive fraction to the negative
> integer part, so it divides by -0.5. With a rescaler offset of 6 and
> a source offset of 1, this gives -11 instead of 1 + 6 / -1.5 = -3.
> 
> Negate a positive fractional part when the integer part is negative.
> Leave the fraction unchanged when the integer part is zero, since
> the fraction then carries its own sign.
> 
> Test -1.5 in both formats and -0.5 in nano units.
> 
> Fixes: a29c3283653b ("iio: afe: rescale: add offset support")

Hi Carson,

As Andy hints at, this is not a valid patch that I can apply.

Also, whilst negative scales can occur, they aren't that common.
Is this a bug you've hit, or the result of some analysis of the
code?  That changes how quickly I might merge a fix.

Please keep tests and code changes in separate patches.
Whether people choose to backport additional tests is up to them
but good to not require them to do so.

Jonathan

> ---
> Changes in v2
> - Replace the invalid nano input with (-1, 500000000) and add a
>   separate check for (0, -500000000). Thanks to Andy Shevchenko
>   for pointing out the invalid input.
> - Avoid abs() altogether. Only a positive fraction is negated,
>   so there is no risk of negating the minimum signed value.
> 
> Coevon helped trace the read callback. Codex assisted with analysis,
> the fix, tests and commit message.
> 
> An isolated Clang harness ran the offset path with a stub source
> channel. Both new -1.5 cases failed before the fix and all 13 offset
> cases passed afterwards. No in-kernel KUnit or hardware test was run.
> 
> v1: https://lore.kernel.org/r/CAMrKeeF+cvYPNNA39pzpyam1OrRjo=B02eQ3YNssqy4LpHJ5Pw@mail.gmail.com
> 
>  drivers/iio/afe/iio-rescale.c       | 18 ++++++++++--------
>  drivers/iio/test/iio-test-rescale.c | 27 +++++++++++++++++++++++++++
>  2 files changed, 37 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/iio/afe/iio-rescale.c b/drivers/iio/afe/iio-rescale.c
> index c01292a15a29..b1b9a8a64c57 100644
> --- a/drivers/iio/afe/iio-rescale.c
> +++ b/drivers/iio/afe/iio-rescale.c
> @@ -13,6 +13,7 @@
>  #include <linux/module.h>
>  #include <linux/platform_device.h>
>  #include <linux/property.h>
> +#include <linux/units.h>
> 
>  #include <linux/iio/afe/rescale.h>
>  #include <linux/iio/consumer.h>
> @@ -112,7 +113,7 @@ int rescale_process_offset(struct rescale
> *rescale, int scale_type,
>                            int scale, int scale2, int schan_off,
>                            int *val, int *val2)
>  {
> -       s64 tmp, tmp2;
> +       s64 tmp, mult;
> 
>         switch (scale_type) {
>         case IIO_VAL_FRACTIONAL:
> @@ -127,14 +128,15 @@ int rescale_process_offset(struct rescale
> *rescale, int scale_type,
>                 *val = div_s64(tmp, scale) + schan_off;
>                 return IIO_VAL_INT;
>         case IIO_VAL_INT_PLUS_NANO:
> -               tmp = (s64)rescale->offset * 1000000000LL;
> -               tmp2 = ((s64)scale * 1000000000LL) + scale2;
> -               *val = div64_s64(tmp, tmp2) + schan_off;
> -               return IIO_VAL_INT;
>         case IIO_VAL_INT_PLUS_MICRO:
> -               tmp = (s64)rescale->offset * 1000000LL;
> -               tmp2 = ((s64)scale * 1000000LL) + scale2;
> -               *val = div64_s64(tmp, tmp2) + schan_off;
> +               mult = scale_type == IIO_VAL_INT_PLUS_NANO ? NANO : MICRO;
> +
> +               /* The integer part carries the sign unless it is zero. */
> +               if (scale < 0 && scale2 > 0)
> +                       scale2 = -scale2;
> +
> +               tmp = scale * mult + scale2;
> +               *val = div64_s64(rescale->offset * mult, tmp) + schan_off;
>                 return IIO_VAL_INT;
>         default:
>                 return -EOPNOTSUPP;
> diff --git a/drivers/iio/test/iio-test-rescale.c
> b/drivers/iio/test/iio-test-rescale.c
> index de4a09f432c0..9f75ec87ad44 100644
> --- a/drivers/iio/test/iio-test-rescale.c
> +++ b/drivers/iio/test/iio-test-rescale.c
> @@ -571,6 +571,33 @@ static const struct rescale_tc_data offset_cases[] = {
>                 .schan_off = 14,
>                 .expected_off = "-78", /* -78.50185091745313 */
>         },
> +       {
> +               .name = "IIO_VAL_INT_PLUS_MICRO, scale = -1.5",
> +               .offset = 6,
> +               .schan_scale_type = IIO_VAL_INT_PLUS_MICRO,
> +               .schan_val = -1,
> +               .schan_val2 = 500000,
> +               .schan_off = 1,
> +               .expected_off = "-3",
> +       },
> +       {
> +               .name = "IIO_VAL_INT_PLUS_NANO, scale = -1.5",
> +               .offset = 6,
> +               .schan_scale_type = IIO_VAL_INT_PLUS_NANO,
> +               .schan_val = -1,
> +               .schan_val2 = 500000000,
> +               .schan_off = 1,
> +               .expected_off = "-3",
> +       },
> +       {
> +               .name = "IIO_VAL_INT_PLUS_NANO, scale = -0.5",
> +               .offset = 6,
> +               .schan_scale_type = IIO_VAL_INT_PLUS_NANO,
> +               .schan_val = 0,
> +               .schan_val2 = -500000000,
> +               .schan_off = 1,
> +               .expected_off = "-11",
> +       },
>  };
> 
>  static void case_to_desc(const struct rescale_tc_data *t, char *desc)
> 
> base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a

