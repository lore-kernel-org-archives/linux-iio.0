Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476775;
	b=bmZrdWtQGygYtMvsPbq2GVgixvsPvy3BnuTDn2WzJcBzT5UsjcHdNO1YKLUSSq2Lfu3U
	 Jl7KM/S61NU/6fqQNGPn2Y+dFd7UaeCbmLOHPu2cA0G3uABG9WAGWkB66xWRs/q/QG3fh
	 CqR0LwAVgvY+M5d2XM61J+JvYeY1CpuipRPQgL7NIx3NDLdOo9fJGwH7vFe15PUTqYJy4
	 6eFtdOpXMHAjUkCtanOFgwXLbljhe0r15aA+TpoaGkjxZY/gJy8TrSIjUzUbOGWcSylyq
	 PkDaZ3vN9tLklBYfbndzRKFyDygLNrQckUoS9DeYbrhI0x6wTVSBRm6qnM80SUu1TFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476775;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=A5NPBQxnTr566R+TTTx/VLX+tltQW+lrYMjnRAVX7GI=;
	b=mtXGrCATr/iHnzJ8rF0+6TmjUZZ7xuB204v/uHd61SIaro0QJhfJG1IPrYD5cozn64M6
	 WMgxz5d/NGLnwl+8D3eXIBdbPtXSvrWywfLDzyU7gdSUUp9QlcfZnXpYxsEp5QuUdPkOr
	 MEUvaavfm2z12uAQDX+UBGYQvGWcXz2KtxkSkkfCRjAMUmIDiSo+caTa9z3Su2RWkixjL
	 vZHeDvnIuRtI8tMDRRhLfHp2b4GGaUmAw1v9RXh77geKCZr42X5ElGeOsvhyV+sdpRtUZ
	 MPCGFguDRVa1h43kfWjYuCJmxXF+RzORKOPHRj0Hv4UR+ECEFq3duyira3L1RAUOdhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQRj5nx+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67EA606A31F;
	Mon, 28 Dec 2026 16:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQRj5nx+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA4541F000D9;
	Mon, 28 Dec 2026 16:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798476774;
	bh=A5NPBQxnTr566R+TTTx/VLX+tltQW+lrYMjnRAVX7GI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZQRj5nx+rZBgz+n14jMB7TCeYXISn7+11WbBYXujQISva09rgtTWCNAsH3XNyzJr1
	 UZ8B3OBEyULkJHDchJizatrgSenUfyCyYSTTQKmrGpHPZKwjjuay9BwPPXthzLbLM7
	 hJrQUvd3vnu0WzaEz7pXM6Lq8VzifnycuxfF5KQhOXB0U7GlLXxorUjkECU9OOTg5E
	 M2Zh47e3UDpQGm9TG5OvLAzi5liCzTNh7kYx2+REs1gYnLEpm0lSC/Cz1TamAkeTA+
	 xCw/4I02zr0aXAACBukXYBl3h5St5MRAyV+Zzx4Xrt949rsZmJGeLjGBbgM72ny3Q/
	 t14Ou4NfVIVww==
Date: Mon, 28 Dec 2026 16:52:45 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Zhang Zichun <zichun.zhang.dev@gmail.com>
Cc: jagathjog1996@gmail.com, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: iio: imu: bmi323: Add Bosch BMI423
Message-ID: <20261228165245.0de1c086@jic23-hlaptop>
In-Reply-To: <20261225121641.64137-2-zichun.zhang.dev@gmail.com>
References: <20261225121641.64137-1-zichun.zhang.dev@gmail.com>
	<20261225121641.64137-2-zichun.zhang.dev@gmail.com>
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

On Fri, 25 Dec 2026 20:16:40 +0800
Zhang Zichun <zichun.zhang.dev@gmail.com> wrote:

> The BMI423 shares the same power supplies and interrupt pin
> configuration as the BMI323. However, the two devices have
> different register layouts and are not register-compatible.
> 

Is doing a v2, wrap to 75 chars not around 60.  Otherwise seems fine.

> Add a separate compatible string for the BMI423.
> 
> Signed-off-by: Zhang Zichun <zichun.zhang.dev@gmail.com>
> ---
>  Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml b/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
> index 7bf8294a8f2e..468c4880313d 100644
> --- a/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
> +++ b/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
> @@ -17,7 +17,9 @@ description:
>  
>  properties:
>    compatible:
> -    const: bosch,bmi323
> +    enum:
> +      - bosch,bmi323
> +      - bosch,bmi423
>  
>    reg:
>      maxItems: 1

