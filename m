Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603039;
	b=lk/QSHF1UxwXHmYXjrWDICcZbcbNeKFvlUWmHA7QSOssR3P+gqhFLZr60qelo2mF/5KM
	 3lrICTkMTUczGXBYsIPf/7X+N0G8b4yGfeldERkmkjyCdySVgs/o6DciP8yYu7zdGq8Ob
	 Wox6sfYXLsQZu9gB/XWjJftfMrVJg0Jsoa20Y5jOr1cMuZgD3w08X7sqW4KEGMFjhb+B4
	 hDus1cYuNZ9/CWCCqPrBKACtVrepaNMavMwvQzD4oIZR/47JoWKyWkiICI7yuaBuIk1ed
	 zARuzMjhkshGCfMjIW5+UiI84PZYUpNriiwqgVI1eRDUQOOWCTwdaS/EBiE+1MzesRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603039;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fAsyk9Me1ngQ5aIY3mgeBr78om+/0bAnbbyBSACJ8Vw=;
	b=SexFYSOYuGxGcEGTm902Z7wx/7FNhLx7wX7pa7QUOo2nyJ4vb30tUWG/INEfjSmde4km
	 Y1E1JLs2JJWJoNhfXaJLp3Ru77EikuHKJKIKyqzbDlGGO3Pp1WPOznpiZLX7Og86mPvcE
	 vK1RhEFI61XMn4ztbKb5TeDLxt5dVDRf6m+HHO0aN+SMcs+P4dgQTUa/43YDowRwJhgcO
	 Ogk3z2QEzneoKzs1lQpxCzh8Liphv6gG0LNytlDi421fnOJLP6d4Z9Tdc3tu6e+4Q4BE4
	 eRo8zZ/PZ8vpaX+IQhpmSb61aChw3UWmcNOiE6nEGutjVysFnUHXa9MtLtGL1JHoqcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WK4bmhQ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66158606A31F;
	Mon,  7 Dec 2026 00:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WK4bmhQ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A783C1F00936;
	Mon,  7 Dec 2026 00:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796603039;
	bh=fAsyk9Me1ngQ5aIY3mgeBr78om+/0bAnbbyBSACJ8Vw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WK4bmhQ+9m4OS/C/kPCmX4151Q/1M3akl6+36AaWSlIXEEUT/pK/MnYdrEonfF2lz
	 u7PqMZoZ6L4UkSVfwSU9leaXWwYy5z9DzT7Sw8vpISQLSP3+aC4u6lD99wXnu+Tze+
	 mgpx0u/+w4bfAQSHPsyD4/N6nqUvQ+Ibl02UT7HbbrvXsLxq3X60Qt38tycn6SbWoV
	 xw0XHWnEqkPI9UC+VuOgQhMh5RGnagAWSsUeUyPIlVGeJwBwWqvtqSPAq13ZaoUHQj
	 LavHt8kG0B/hfBz3L1KN+fDZjNE/p9kEPc/uPpotuo/mJula4T0tR1TwdS6o77qyAb
	 hEmBB9sZvTKrg==
Date: Mon, 7 Dec 2026 00:23:51 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Rupesh Majhi <zoone.rupert@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Antoniu Miclaus
 <antoniu.miclaus@analog.com>, David Lechner <dlechner@baylibre.com>, Eddie
 James <eajames@linux.ibm.com>, Jonathan Corbet <corbet@lwn.net>, Lucas
 Stankus <lucas.p.stankus@gmail.com>, Marcelo Schmitt
 <marcelo.schmitt@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Petre Rodan <petre.rodan@subdimension.ro>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>,
 linux@analog.com, linux-doc@vger.kernel.org, linux-iio@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@intel.com>, crofts@kernel.org
Subject: Re: [PATCH v4 1/7] iio: core: move iio_get_debugfs_dentry()
 kernel-doc to the C file
Message-ID: <20261207002351.5d59979b@jic23-hlaptop>
In-Reply-To: <20261206100326.45569-2-zoone.rupert@gmail.com>
References: <20261206100326.45569-1-zoone.rupert@gmail.com>
	<20261206100326.45569-2-zoone.rupert@gmail.com>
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

On Sun,  6 Dec 2026 12:03:20 +0200
Rupesh Majhi <zoone.rupert@gmail.com> wrote:

> The kernel-doc of iio_get_debugfs_dentry() is in iio.h, above the
> CONFIG_DEBUG_FS ifdef. Move it next to the function in
> industrialio-debugfs.c.
> 
> That file is not in the generated documentation, so add it to core.rst
> to keep the function there.
> 
> Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>

https://sashiko.dev/#/patchset/20261206100326.45569-1-zoone.rupert%40gmail.com

Looks like a minor update is needed to the doc to add
a Return section.

> ---
> htmldocs: the function is in driver-api/iio/core.html before and after,
> with the same text. The page does not depend on CONFIG_DEBUG_FS.
> 
> Cc: crofts@kernel.org
> 
>  Documentation/driver-api/iio/core.rst | 2 ++
>  drivers/iio/industrialio-debugfs.c    | 5 +++++
>  include/linux/iio/iio.h               | 4 ----
>  3 files changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/driver-api/iio/core.rst b/Documentation/driver-api/iio/core.rst
> index 42b580fb2989..02229605531f 100644
> --- a/Documentation/driver-api/iio/core.rst
> +++ b/Documentation/driver-api/iio/core.rst
> @@ -180,3 +180,5 @@ More details
>  .. kernel-doc:: include/linux/iio/iio.h
>  .. kernel-doc:: drivers/iio/industrialio-core.c
>     :export:
> +.. kernel-doc:: drivers/iio/industrialio-debugfs.c
> +   :export:
> diff --git a/drivers/iio/industrialio-debugfs.c b/drivers/iio/industrialio-debugfs.c
> index a8a3c7a3e85d..a331a7c6f8da 100644
> --- a/drivers/iio/industrialio-debugfs.c
> +++ b/drivers/iio/industrialio-debugfs.c
> @@ -25,6 +25,11 @@ static struct dentry *iio_debugfs_dentry;
>   * There's also a CONFIG_DEBUG_FS guard in include/linux/iio/iio.h for
>   * iio_get_debugfs_dentry() to make it inline if CONFIG_DEBUG_FS is undefined
>   */
> +
> +/**
> + * iio_get_debugfs_dentry() - helper function to get the debugfs_dentry
> + * @indio_dev:		IIO device structure for device
> + */
>  struct dentry *iio_get_debugfs_dentry(struct iio_dev *indio_dev)
>  {
>  	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(indio_dev);
> diff --git a/include/linux/iio/iio.h b/include/linux/iio/iio.h
> index 8b3fd7673293..5104392cce38 100644
> --- a/include/linux/iio/iio.h
> +++ b/include/linux/iio/iio.h
> @@ -1000,10 +1000,6 @@ __printf(3, 4)
>  struct iio_trigger *__devm_iio_trigger_alloc(struct device *parent,
>  					     struct module *this_mod,
>  					     const char *fmt, ...);
> -/**
> - * iio_get_debugfs_dentry() - helper function to get the debugfs_dentry
> - * @indio_dev:		IIO device structure for device
> - **/
>  #if defined(CONFIG_DEBUG_FS)
>  struct dentry *iio_get_debugfs_dentry(struct iio_dev *indio_dev);
>  #else

