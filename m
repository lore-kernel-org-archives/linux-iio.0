Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133078;
	b=nWbbKsfqdViE5LAvHIibBqmBlARdJLcXXdhHH7BqbQ15zEkCwN50NFDJ86JzNuvIbI25
	 Qyl65y9uw+R9eGkY6OOW5LNhsidVaurqm4LL1sOf7D0+oTAL0v309ajQD83U4lkaKvT9V
	 RgveUJDrQCayMF1BRc9Z7mFqd8RQofIfoHa+yXiFa9x0tnrp84pLl/MGZCd8mL1BiGFNa
	 7kmDfXabW7qB50xszmSMuD/6wCieW9bThBm7J6RfM4qou8Vll4TGSSAnuWJ84x8KOqBnS
	 SD9IRRu6PcNpnKnzMEu4IJ/icfTlwMLqTWDzBWP1rg5Htc3UsnLWliXz181e++5W0aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133078;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TGM3+8Ynj7vOuZ4wR6pOEhe1cwRv9aeevwBg3/C9F6g=;
	b=iv9wJOBI1rR0Z36YKJS7HRlW9Igg/hRs5Ysr0ffk2qBVZ9kpDjrfXkk4w2tue6NiW3ZW
	 W1AWjLyllL6G1ibrDlaUEszmD4Lv1FH9T+F2jz7N4sTUb0FSngXbX7qkHiwd11qLC2G2w
	 j+7ankGYPCxwPeUmNmzuviSBAHBn/pGo1TjPsoLqDXfHSSmwxVi08JxHW0uSk24Bihgpc
	 gPTS0tJPJk93uT1htMnYBcc8WECZ3CtiobH5thNRgyPMgBQppCLOkP+vUOWZmfmw5IMHy
	 q6eeMWHOak/r8YMkcU1T7RZ+UAA+oUaA6R9xk3QfmDL92RRqfSjNTL1Pwbv5BpTZ/uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vc95Tz1N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C373E606A31D;
	Sun, 13 Dec 2026 03:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vc95Tz1N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2B3B1F01562;
	Sun, 13 Dec 2026 03:37:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797133078;
	bh=TGM3+8Ynj7vOuZ4wR6pOEhe1cwRv9aeevwBg3/C9F6g=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Vc95Tz1NBMi7ds8iAO0dftS479ePULJDMV+U2YQwE/Al8jiPyLtAw1gf49QMQ9O2K
	 665F8Y3Z/UY+KomkpnQ5bMbIHpG3flHIdc5Prld+fUVwtWbCsbLXue6+KnPllK/jTo
	 MR03q4D5ksbHQcDHofvpVUkwcTKqY4dXmj/6GLG3tSSRgS7RkgovSNiNcX2k3BSXgG
	 NE8nsW/taVcmu+2EKb0ZJt/D7cPcWRV43picK9ErdH1kBgtBO+jfLaKuJpz18Xy1SV
	 vfelyFA22vKBl8VvukakkbGivY1crErR2m8wWlxw755b3JZot8iTVcl2UGwAtR4TS4
	 YPHIOXbnpvNiA==
Date: Sun, 13 Dec 2026 03:37:53 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Akhilesh Patil <akhilesh.patil@linux.dev>
Cc: andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
 joshua.crofts1@gmail.com, siratul.islam@linux.dev, maxwell@maxwelld.cc,
 u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 akhileshpatilvnit@gmail.com, akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v3 1/2] dt-bindings: iio: chemical: Add aosong acd10
Message-ID: <20261213033753.447c4d9d@jic23-hlaptop>
In-Reply-To: <aacf4b0bcbf9aa91dc6b7348dead329503052c6b.1796958812.git.akhilesh.patil@linux.dev>
References: <cover.1796958811.git.akhilesh.patil@linux.dev>
	<aacf4b0bcbf9aa91dc6b7348dead329503052c6b.1796958812.git.akhilesh.patil@linux.dev>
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

On Fri, 11 Dec 2026 04:12:31 +0000
Akhilesh Patil <akhilesh.patil@linux.dev> wrote:

> Add bindings for acd10 CO2 sensor. This sensor has UART serial interface
> with 1200 baudrate and can measure CO2 concentrations in the range of 400
> to 5000 ppm.
> 
> Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
A couple of trivial things.

I didn't have anything else to add on the driver patch.
> ---
>  .../bindings/iio/chemical/aosong,acd10.yaml   | 36 +++++++++++++++++++
>  MAINTAINERS                                   |  6 ++++
>  2 files changed, 42 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> 
> diff --git a/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml b/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> new file mode 100644
> index 000000000000..fd7b762cbb0d
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> @@ -0,0 +1,36 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/chemical/aosong,acd10.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: aosong acd10 carbon dioxide sensor
> +
> +maintainers:
> +  - Akhilesh Patil <akhilesh.patil@linux.dev>
> +
> +description:
> +  aosong acd10 is NDIR CO2 sensor with measurement range of 400 to 5000 ppm.
> +  It provides serial interface over UART communication with fixed baud rate of 1200.

This line got a bit long. I think bindings are still wrapping to 80 chars in general.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index e8f06145fb54..18da72d2064b 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -3743,6 +3743,12 @@ S:	Supported
>  W:	http://www.akm.com/
>  F:	drivers/iio/magnetometer/ak8974.c
>  
> +AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
> +M:	Akhilesh Patil <akhilesh.patil@linux.dev>
> +L:	linux-iio@vger.kernel.org

Drop the list.  There is a patch under review that drops all of these
on basis that scripts will get them from the top level IIO entry anyway.

> +S:	Maintained
> +F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> +
>  AOSONG AGS02MA TVOC SENSOR DRIVER
>  M:	Anshul Dalal <anshulusr@gmail.com>
>  L:	linux-iio@vger.kernel.org

