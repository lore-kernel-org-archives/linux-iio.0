Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411448;
	b=sLkodb+WJTO2JAnTwbKdRyczq9v4By0zxIpWoE9qLlD0PNllqY639etGPt9pYutO2XHA
	 Ihmxe5oqdULGHNBRjRkUgJRJW38Hu+anG2t7wK9Qva5miTCk25Z420Q8zzwWBAd5kffiM
	 T308VCJFBsp7EqmjRmzIstHrWVkqskomn/PjayINSxNmqzOr6rCVd0PTyQcXjfiFyRZZH
	 n9EeTGPpgbxBTz6fFfCfXRtnR733ckKhBlHOjVtJYaOX6ANnNGZYBRN2qGw+WNbG1Hd8L
	 IC2oU/DsU6AqC3uifXtmLDXJ6HKu3MkKisPRBenXuBrFsCyUjljyhiCqbqX8FAFvTag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411448;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1lfV+JmELjccpCcpS4RjWnjWC6b7s/7t8PVIt2c2CYE=;
	b=hbEVChWBc5t6z9aQqM1vzJICJz5wU9k2o5yc6s6jUYtOvHFNZnpuJGUWBqI8SQWE0W5J
	 Uyr1s9oP4/ZIdqvOlMhMATZSZVH+32G/WWcDdImjmKsOswxqeYWielh52vvnXRWgs8grA
	 TgYPKPtSrw/RG4xFAdcd9V5MZL50H1aUW+sh83PR4HII/hu4jPuV5e//pFBxUbZIjFEK5
	 MJFUgKSCFZhF5cT4NJ7ERxQk+vsofnM3FOIimLsh/hnLd5VX72wrTKw95Y86Hel+cDLQ+
	 FWwgUx/mLttqc3SlYqJCDKW3pdSvRji12+Tv9GjuWJWFUHiwpRpdq0l/mC7XHLMYRbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7DrkRH+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206E2606A31F;
	Wed, 16 Dec 2026 08:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7DrkRH+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1EC91F01562;
	Wed, 16 Dec 2026 08:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411447;
	bh=1lfV+JmELjccpCcpS4RjWnjWC6b7s/7t8PVIt2c2CYE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B7DrkRH+yM0wI1gKapvLqYpyB4xyzmRNvVpMAgskHKCubrGG5dCRlRzUPvYGPyyj/
	 Ff9B3bF/nm3LVuoBq1/28VVXzyWYCtKPyXTwJhJr3ii5UJS2S/PAFMDXIrcAnYcZ9S
	 fiQ8JsnN03vdYarX1+JukapnvKanQtXscyRuzCymNojmoiFGcj0+hFMJ5fSlaMDhSQ
	 AWyBFCHP6I9zF8H8yTCkoq/7DZ0ZyWKA0mrTCGPZuDAlRUPKAhrDfnGZ45qKSdlzAn
	 gXc0UnukzCfVQiQSdBlZ5FQLO//ElakJAC98ahWIMekGzN4DoX7EGgsHF1wmPV53ho
	 8QyB6vlwG0K0A==
Date: Wed, 16 Dec 2026 09:57:24 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Gerard Marull-Paretas <gerard@teslabs.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: iio: imu: bosch,bmi160: Allow both
 interrupt pins
Message-ID: <20261216-fluffy-thundering-puma-d54fd5@quoll>
References: <20261215123006.81937-1-gerard@teslabs.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215123006.81937-1-gerard@teslabs.com>

On Tue, Dec 15, 2026 at 01:30:06PM +0100, Gerard Marull-Paretas wrote:
> diff --git a/Documentation/devicetree/bindings/iio/imu/bosch,bmi160.yaml b/Documentation/devicetree/bindings/iio/imu/bosch,bmi160.yaml
> index 2cf8a0c7eb4c..a4a724a2bd03 100644
> --- a/Documentation/devicetree/bindings/iio/imu/bosch,bmi160.yaml
> +++ b/Documentation/devicetree/bindings/iio/imu/bosch,bmi160.yaml
> @@ -26,15 +26,17 @@ properties:
>      maxItems: 1
>  
>    interrupts:
> -    maxItems: 1
> +    minItems: 1
> +    maxItems: 2
>  
>    interrupt-names:
> -    enum:
> -      - INT1
> -      - INT2
> -    description: |
> -      set to "INT1" if INT1 pin should be used as interrupt input, set
> -      to "INT2" if INT2 pin should be used instead
> +    description: Specify which interrupt pins are in use.
> +    items:
> +      enum:
> +        - INT1
> +        - INT2
> +    minItems: 1
> +    maxItems: 2

Beside Conor's comment, also:
minItems: 1
items:
 - enum: []
 - const: INT2

 Best regards,
 Krzysztof

