Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934885;
	b=JCH+LwResPo2kWIzgjmFauoSCW5Rm8CdYOEpkjPlWK1s+equP5Sn6ZPkyNsS8ngS310b
	 FlGqG8S05xjasRoVy8aFCU8bvYAe5rvtA7zuW7t/61jCU9xJ/n+84lRPDEVL0WnxpaP8D
	 th6AraYufKC/i/c7omrmTkEMvI/CrZpx9YTWctWnVzJ3AgDeBGfFQNMeKJ7Wg0qjteprl
	 7VNcM9cIaFJGeMu8AGUrkdNUWF5TLU9bZfAfOpbg6CpXVLVXFmJkdq81DZ2IbZiMYB7iY
	 rzwpUC2S4rjUvje2aYWbIVmWi2tzsNF2m/1vFghGmDD4gJv4ln9bZEidqq+RtA4l2mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934885;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=OK2rCk5x8H97+190yDqwZp9bqAEHu0hMvhShE64bIpk=;
	b=5qhqJVQS69MnOsnKAR8Hrd2i4k5et/RmO+VBkd0SGU5A/H/LqnLm2+H4DGjkV3mfbDBe
	 5yvHNxXtQiQoYYBkuUNOT44BP541RziJUbP+3f3ax5e9EpKpXXYH92Why1N0NfvHzfrqE
	 /ncb/istTQXc00rSi3yUMObpdsqHYW+mfgRnefej9Sjsq0WQcROSHGaYpj5hykt7DucdZ
	 E1X+SsKHTs+rUcON9uwSCiOZ8ys/ntcehAzvqHpH1qekRZuatjfL1MFJuqXkniAI9fetn
	 1EjnZacpEIR1g2Exik31lF/6lqT8SJXqnSxNGM3SseWR4GWpDZYI9HYJC3OozBcM95w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCRkFW53;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9325B606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 20:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCRkFW53
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C51D1F0092B;
	Thu, 10 Dec 2026 20:34:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934885;
	bh=OK2rCk5x8H97+190yDqwZp9bqAEHu0hMvhShE64bIpk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VCRkFW536RoFMj/db/+I/pHtipoAlmx9Szw9RelC+wLhBSJNSf/dNi4ES8cYvc0CT
	 1Pa6jwoxA58HDutpdEpaWcMBMwdSw7XRC96hharGqEyAfCZak0il1SD1xUkglCd65n
	 CfHeXnfW+aOImovfJ++Dm9uZbhbaOhlDEtIPsSFEU+FYFIdkun4jO3h5EX13RShqu6
	 Nb4OHIQJEPb6WOWh9luWHQQKDkcWwX2TaMzuQcnKwpVf+rwn3LTEh3aoEvZMIXIrq5
	 3FKfyXy5ATTIGz5hujR5nyV1gvT4aVxSQuxpYx/dLRNUEeta4AyuG5tRMc38lgmQ2U
	 A6qDuWwpIuRRg==
From: William Breathitt Gray <wbg@kernel.org>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: William Breathitt Gray <wbg@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 2/2] counter: MAINTAINERS: Drop redundant iio list from drivers
Date: Thu, 10 Dec 2026 15:34:39 -0500
Message-ID: <20261210203439.287053-1-wbg@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210072215.23745-4-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261210072215.23745-4-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2033; i=wbg@kernel.org; h=from:subject; bh=7K1Bb/7iAe+0UCuxEqHWtN9C7pSYuUcq7ON6KmK+5i4=; b=owGbwMvMwCW21SPs1D4hZW3G02pJDNnSPGeuZeQZq/YoK/9+ILr10weuB5Lyf7eEKjueudw/K VxXP8iuo5SFQYyLQVZMkaXX/OzdB5dUNX68mL8NZg4rE8gQBi5OAZhIxQWG/2VPn67L+29n9n3S uqkvGo4aHlDZuyFop/I53UnFj9ovcmoz/A+SWLLluOvBc9edrnXWp7H+m3dltrGm0W2H5w/FLkk 05nMBAA==
X-Developer-Key: i=wbg@kernel.org; a=openpgp; fpr=8D37CDDDE0D22528F8E89FB6B54856CABE12232B
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 08:22:16AM +0100, Krzysztof Kozlowski wrote:
> Individual driver maintainer entries (not subsystem) do not need to
> repeat the generic subsystem mailing lists in "L:", because
> get_maintainers.pl will get them from the subsystem entry. They only
> need to mention additional lists, e.g. SoC-specific ones, or list the
> IIO if it includes any file pattern not matched by the subsystem entry,
> like driver-specific Documentation/ABI/ files.
> 
> Having the list address listed for each driver entry is noticeable
> duplication of data without any benefits.  Better if entries contain
> only the useful part of information.  If list address is ever changed,
> then less places would need to be updated.
> 
> Change has no impact on get_maintainers.pl output when used by tools
> like b4, but when used manually the output differs a bit:
> 
> $ scripts/get_maintainer.pl -f drivers/counter/interrupt-cnt.c
> Before:
>   linux-iio@vger.kernel.org (open list:INTERRUPT COUNTER DRIVER)
> 
> After:
>   linux-iio@vger.kernel.org (open list:COUNTER SUBSYSTEM)
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> ---
> 
> Changes in v2:
> 1. New patch
> ---
>  MAINTAINERS | 8 +-------
>  1 file changed, 1 insertion(+), 7 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 5891bd4004fd..bf1cde20a386 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -250,7 +250,6 @@ F:	drivers/gpio/gpio-104-idio-16.c
> 
>  ACCES 104-QUAD-8 DRIVER
>  M:	William Breathitt Gray <wbg@kernel.org>
> -L:	linux-iio@vger.kernel.org
>  S:	Maintained
>  F:	drivers/counter/104-quad-8.c
> 
> @@ -6983,6 +6982,7 @@ L:	linux-iio@vger.kernel.org
>  S:	Maintained
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/wbg/counter.git
>  F:	Documentation/ABI/testing/sysfs-bus-counter
> +F:	Documentation/devicetree/bindings/counter/ti-eqep.yaml

With this line fixed in the next version,

Acked-by: William Breathitt Gray <wbg@kernel.org>
