Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981068;
	b=ZCzzapYVHPr4tR9L4J8coAWJUgGnzSRh4ngy3h7Y5xfaoSjS+QzryS4XYYzI9+5qwH+B
	 OSx6mmKYMvjKHBUmuUVFZQXYA8Pm7fSBidyy4CU1XMY3s2t4AAN6OrjIIRBTrpM01j/+b
	 k1C+jY3V17jejBQDiknEc52KuQaD6T2dV4kVyXsj66Fk7+LOKxpXzy1GkwIUnvzDBTNQS
	 h5jPIQqiB+GcTkycnC6KVisXLaK4eUkQ3hsgMFuVOf9RK961wraQQc/Y9xTUVpJd+9J7a
	 G3qVprtaL2g2zL7qI7piVDMgQXU2Pm3vn6w4Rp2dqnlcDYK8y0EDwfVUxNNFKD3vurA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981068;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0cHjNc6Z91zp9G7VyE06gEsBikzkyc07+fVoZkUjWEc=;
	b=V6ru/H5UCG/A3b9za7GKtKSPN6Xr7Q708GLCceZqURy1KoYjjwIm11/mSUm5n1Pp8dDR
	 diAH0sZRA7eV/s2e2fDbrMve/qgRnByX2HGIc+xIFGL99lnqvzYA7VZuO5iemAqvAl7j+
	 pI78G9wX40e13U6bD/8b0X04q/G0xZRoY2oBvVWC7Q+XFINabu0qKmy9/vt1Dg8WchLJP
	 D5SjxXbHonzD+E8wZnNCvVUFUtXpkP7CKqWFe6PI3G4YlpBbZFXjkruB3oy72fPysAFYR
	 0tO+QxurT1n0ZFn6jhMIL6st6ToJEoh513MJm3IoVkyigB33Z0JXLKbsG6Y4a3e2Vew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CHLI/whn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D49B606A334
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 09:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHLI/whn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5491F00A06;
	Fri, 11 Dec 2026 09:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981068;
	bh=0cHjNc6Z91zp9G7VyE06gEsBikzkyc07+fVoZkUjWEc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=CHLI/whnIbRNLPywBXSu76opA7SRTn5qM2SfXHplpnXBHHnSjxFWfXI28OHrpmuEL
	 sJI83X9yv2pypugWTo4IpD2ozZPzdXOwrjo6jQ2z47YAjSbAwJAVBDeltDnPueRWs6
	 Pz3j4PDKPxHcVQ8g5rVlG2xo137279ggUL9/5OyRy6BVHTHf8BiUIHGuZTPkL8QYh9
	 czXiV8IvlVmG6Kttg3sgnspba6DDwuG+NpWHkipmsWZ9QV5Xxzb8n5PWWc20lkG9r8
	 cNsS2Je+SzwMQvaPVTbbXG4GdQ6DCSivrGsiEKuPfeqPkJLPK6bwU0kjnTb/rEnYFI
	 ZN6dAHxgCoEBw==
Message-ID: <34f0b528-d488-4e6b-a962-bdc7aea1888f@kernel.org>
Date: Fri, 11 Dec 2026 10:24:25 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 3/6] iio: potentiometer: max5481: Follow IWYU principle
 for header includes
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org
References: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
 <20261210-b4-max5481-cleanups-v1-3-3a00f695be41@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261210-b4-max5481-cleanups-v1-3-3a00f695be41@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 10-Dec-26 22:28, Oscar Alejandro Sánchez Lucero wrote:
> Add explicit headers for directly used symbols (ARRAY_SIZE, BIT, device
> APIs, error codes, device ID tables, and fixed-width integer types) and
> drop the unused <linux/iio/sysfs.h> include.
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
>  drivers/iio/potentiometer/max5481.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
> index ad105e1de..aa75b4615 100644
> --- a/drivers/iio/potentiometer/max5481.c
> +++ b/drivers/iio/potentiometer/max5481.c
> @@ -7,14 +7,19 @@
>   * https://datasheets.maximintegrated.com/en/ds/MAX5481-MAX5484.pdf
>   */
>  
> +#include <linux/array_size.h>
> +#include <linux/bits.h>
>  #include <linux/cleanup.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/mod_devicetable.h>

No, don't include this one. mod_devicetable.h shouldn't be used anymore.
You can just rely on the respective bus header to pull in the device_id tables.

-- 
Kind regards,
Joshua Crofts

