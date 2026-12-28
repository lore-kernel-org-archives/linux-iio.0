Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462108;
	b=FgQYZWZBiLjCIYiZZ47x1WMhwc1/8VGFoXqTitA8TNYX0pZxwCUk8gE+DDNbuyY6MDq9
	 eohNH72KgKBddmPynFynhgWxfDb+XX3yOpD/DA49J1pvOPRebYAadwvwjlefcwVxWxxG0
	 VMFTBbnX7Jgm9IZRC/xU+pq35Y6Z3f1ONJAslGi4IUfYscNL9uIs1aOxI6On2z5O/MNHG
	 NvhTr5VkG776Wll05YtXSf6HRCMwOXQ/iqsS9HLPs9ig21z3eTmIxEXpP/UTY1fFmSLaj
	 ar59H23GBLL8OAkQ8VlkbFfvZ0TJW7aeEf56lIOwW/EfV6UuzXYV5F3zrNaXjETqupg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462108;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=uC8MOqdBVBW6+mC6AjDGoJJsIkLEFqMllcBZkXHs1FU=;
	b=lKhOaCgyjGLHMEyNPewZqc3IJW356Xw4Y0hoMHm5vuyiryQKHVCequyh8fcLt+N5Rzf9
	 fm6H99Z0/bj0EpeI+dLB+QygRYXsH//FIxskpr9YyQjj5JpYxfhNhufEXkJFnItuLf8mg
	 I1wDWGvb92SjLT/3WMVgPMLr7r3dFbFrCS+bsqj1X0du2ezHmZzRC/U2fGEe4Wg2iltZX
	 6xnkj+w4+DbmaepyIpyohAEulFIICzVyN0RihPaUQH/lR9DhkC8svib35VXAnWib0FbBa
	 giSdEQCxw9szSINWV6dlz+BBKVSOC5ILs1gmONn6OdSVOF0y1vRYSA6t54EAKX/wjiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JeYaGBKp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E9C606A689;
	Mon, 28 Dec 2026 12:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JeYaGBKp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D0C11F000E8;
	Mon, 28 Dec 2026 12:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462108;
	bh=uC8MOqdBVBW6+mC6AjDGoJJsIkLEFqMllcBZkXHs1FU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=JeYaGBKpTxgOgd5UQzQV+OSkF/Bh1NR75aW9AkdygM5YB6QgMYrbi8xf3WHxVBcTz
	 S5P6Za+tmuLU5RBrRjUgi4NQpgTbJjgVZNXZnVUpg5dqAik9vw8sRkjzpwtAi3F4eO
	 O2Yx5tFui4Y5pz5CYONUQs7m9LqCyaXM/fXTl0YJpIy4LyFzhevX5HXNPw7Kim1HFV
	 XrU1awLycoHQoy9TLZ3Bez+burQySR44tZ3XlJ9Ksu3d49vaKOd4Av1EwogqNdKOkN
	 baqY9XkP6bEykgHY6jqFxUW8FhgRcfmB7wDSpJnAlCmFeML5wKzS/r6QFPPRSESle/
	 6VFVCSYa/4luQ==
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
Subject: Re: [PATCH 1/2] dt-bindings: iio: imu: bmi323: Add Bosch BMI423
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Zhang Zichun <zichun.zhang.dev@gmail.com>
Cc: jic23@kernel.org, jagathjog1996@gmail.com, dlechner@baylibre.com, 
 nuno.sa@analog.com, andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261225121641.64137-2-zichun.zhang.dev@gmail.com>
References: <20261225121641.64137-1-zichun.zhang.dev@gmail.com>
 <20261225121641.64137-2-zichun.zhang.dev@gmail.com>
Date: Mon, 28 Dec 2026 13:48:23 +0100
Message-Id: <179846210353.103090.1791819491963156620.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-25 20:16 +0800, Zhang Zichun wrote:
> The BMI423 shares the same power supplies and interrupt pin
> configuration as the BMI323. However, the two devices have
> different register layouts and are not register-compatible.
> 
> Add a separate compatible string for the BMI423.
> 
> Signed-off-by: Zhang Zichun <zichun.zhang.dev@gmail.com>
> ---
>  Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
