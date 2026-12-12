Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116025;
	b=lBs4vKHsDFXy/X6SgFIhmUW9OH+SKPspwuZJJeI1ZAGKaX+rQBC7hxX7+qydg3ZoBIIb
	 tXrQBlgeTHGJlRMwcGq2aNndb5k9+blKKCi1O/CO8O9nkQvmEH0OFpmpjNW6ahNHtcZU5
	 nzn5nLMIT9hYRdtGOQD3HOaBIwseLWuzozc5VLvvvacBudgyJ+Ca0yA1LfX7EVBnOOuzI
	 TVn/SAuCftJt1AzmjAPxi5pYNmsGaeI6nJ5CaITQMDXK94kKG/HqXyIJSthWZTm7vILxf
	 UBoMTOF4VuLm8FRRpY7UpjnqZeTmWFi53MAff5nCJhiMAjJNm2SzgoPGkQ433wLWiUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116025;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6TDT2a3078m2f50wYFc9T54Vjjezo6yZ8eOUZf+AbyI=;
	b=gJwgg5iu/bgeSm4AlJoPgsotsebqQrw0M2bR4ZCM8PkbQ8Taj86QfPyxbeBk5jDkGGgP
	 xOpIdsVR+Pk164DoAfaxCJPL067w3bg9pbE7ngLMHcAl98IsEoUL3UlGsw0omuY0KpQuw
	 hhw22SKWnttuu1BU2ZdgKB6ntbmcjol8TVgTN21gnqxiopQEMz38Hg9/FjSBxDEpEsUYV
	 /vfeDaHnZL4tZSGobe3AV3rIU+ofXNunTLQypDqyqchRy10eMEwjIjLKN/Puyj13T3XZa
	 Gq+Ihuz24i+nlE8PJBkE0fKbc3K0DU2ZGCAgAItV2ltl79fFdsGzBCDAQYH7YTARNEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fv+SqUi1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90DD606A31A;
	Sat, 12 Dec 2026 22:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fv+SqUi1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8BE81F01562;
	Sat, 12 Dec 2026 22:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797116024;
	bh=6TDT2a3078m2f50wYFc9T54Vjjezo6yZ8eOUZf+AbyI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fv+SqUi1ZvAub5bwY6X/oGy+MxlmbUSwmZmso9QZcNlG1Zu6kfHtIz8Qw7yimVi9g
	 pZU1dz/lI8zTi7IkAZPKnY8pXeLwh1Uy5Bk98lEwZAv0okhhnvDYVxRC0iJruvomZI
	 cQWK36a7Eg5+7Bql0oXNV9XH4IUTs1r53BcSUWwPsrUZc/NcXUGzxS1Lx5QcKebR79
	 bJxMjs0YCIbYUjUKngESF9snUvRXaU9aVXixZzCD4HCF03UG9wOc0UQ9FbpVn2Vc+2
	 O7H+QDy2LnlauoXb18UQc2mknpViaWOiV8R+oMq2GIOBIOhxgFXy34P9amFla2eq0M
	 2nlQKwZ9fdNxw==
Date: Sat, 12 Dec 2026 22:53:40 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Maxwell Doose" <maxwell@maxwelld.cc>
Cc: <3514767322@qq.com>, "Miao Tianzhong via B4 Relay"
 <devnull+3514767322.qq.com@kernel.org>, <linux-iio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, "Guenter Roeck" <linux@roeck-us.net>,
 "Aurelien Jarno" <aurelien@aurel32.net>, "Joshua Crofts"
 <crofts@kernel.org>
Subject: Re: [PATCH v3 2/3] iio: adc: add NXP PCF8591 driver
Message-ID: <20261212225340.0c9406a1@jic23-hlaptop>
In-Reply-To: <DNIVLUZ8KNLU.1124Q1XO25EJX@maxwelld.cc>
References: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>
	<20261212-iio-pcf8591-v1-v3-2-ea1c1e66044b@qq.com>
	<DNIVLUZ8KNLU.1124Q1XO25EJX@maxwelld.cc>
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


Indeed some good catches from Sashiko.  Not sure I'm awake enough to
have spotted those :(  The missing xlate is a common thing but tends
to only get fixed when someone runs into it on a board. Then we have
to try and repair a mess.

> Also since this is a combined ADC/DAC shouldn't it go in iio/addac? On
> top of that we still need a MAINTAINERS entry for this.
Hmm.  Good question.  So far only devices where isn't clear if they are
mainly DAC or mainly ADC have gone in there.  This one has a bunch more
ADC channels than DAC ones so I'm not that worried if the author
prefers to have it in iio/adc.

> 
> Thanks,
> Max
