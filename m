Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413502;
	b=VFfm0/38OT8oGuhUVikKApeY+OfAbG3mP30as/bCEeV4gts3nE/xjA9JYzZrf97pCI/e
	 mw04QrfIAvrJCxkd5OETkDGIYjZSaQH/SRNKCtd8reuTAzMKlPtHj5LiQ+B3i1ZjvjAR0
	 BlUHO4hH6hYABGkNd7uiU8+kLcUsJlN9WDedAipF3vZ3slda5yc6H0ceEuLQa0DL9WdYR
	 5OysOrPwXiPOb7QSeZ9o7qGm7DvfKuMbe3+KnVC3yaF8A1gkwUpJY/OcLFLXn9R9PEmDi
	 1HXFsEuseyg5VdOVwDTS/d7BHk8NC15mIgjiUYdMBxnF1sA0Ouu79UnenDSHL7aVJfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413502;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=Cv9mRoScn8XYPmU2mrQye2FsltTynR6P1NeZIPIVb38=;
	b=gdvVVXdpEAoh2oTAT9gc7/t6w++5ZgK9bkDOBQK7rycJqB7ZSpmvCbFgKNlJhwTOb0ud
	 zin86GEQgLIqsjKGvikrTNatK6+HmRLrGRZlsVYXitVD4CENq1rKAk4h33N4rNvd25ER0
	 mNqNDOOu5ssEwye8bTHiTLKYMZkrEj6ldGIYNyNaNxdIXM+EqWJJkR1sGptLri/awKEf6
	 KAF5pYqCDOPa1YNRdNesOOznnhPjJVowLgQ9DevfOFn6R/Ru5TjpvLSSNu3F1vRFwmmkx
	 jvp36BLVt8MkoaLfIOxbca0X6UoA+/npj1p1yzNPrsC+0U3ydknUeoyurG76l2c9cJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SY7E9Tpy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CF9606A31F;
	Wed, 16 Dec 2026 09:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SY7E9Tpy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 404131F00936;
	Wed, 16 Dec 2026 09:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413501;
	bh=Cv9mRoScn8XYPmU2mrQye2FsltTynR6P1NeZIPIVb38=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=SY7E9Tpy6Doh+mrG/KP85yt6jZxRx5sRbruRgrMSMAplKXo8oLFtsLTHgpMEPSEdO
	 FsFGUHDR0jdBnm2qUjkDuD2KzV/nPtvlzzXZxsr+bV+a3mYY6bsA14gc0VFpHPxqyK
	 T2qRK+YL/nvCF0IlKyYBNgjoXej16e2gOx3vNJzezYXtTAr04Rz+Z3vnn7rUI/URjR
	 WOYq1/l8O9dfoiMXsGRWw+Wtpb3Tq5BUYRvGitZmh5xbsB1AMmMIwbD2LViWhvaJKg
	 oKxsZyZi5z6F6w+pQDeg3QE/rbXov7pyf+6FCkZGCSOyGBhjuI+QjZR3UDOpDbZR+J
	 UgZSrksK8WJ3g==
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/2] dt-bindings: iio: accel: add the Bosch BMA530
 and BMA580
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-b4-bma530-v2-1-b309a8948973@gmail.com>
References: <20261214-b4-bma530-v2-0-b309a8948973@gmail.com>
 <20261214-b4-bma530-v2-1-b309a8948973@gmail.com>
Date: Wed, 16 Dec 2026 10:31:38 +0100
Message-Id: <179741349859.18224.1093545951465085128.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 19:15 -0500, Haipeng Lin wrote:
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    minItems: 1
> +    maxItems: 2
> +
> +  interrupt-names:
> +    minItems: 1
> +    items:
> +      - enum: [INT1, INT2]
> +      - const: INT2

This should be explained in commit msg or description.

Lack of SPI as well, although honestly its almost trivial to add SPI
support, so I would expect it to be present.


Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
