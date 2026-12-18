Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618747;
	b=TEU0rYP5bsWFRGHH7m8lwN0sP+iuqONeaYTmoNmVQ3delBnYJlmR6FDvYve5spUqaUH3
	 yQvdW/dqSFw2iaUESiKtwM0GzpOfF9w0Ueh6yzrTspmIaoSM3Iye6chDWvSL5QOmMdR7E
	 9Uopa5brTDTB5LLUEV/tOmvCsPMy+bWvakpgI7BzIhxKrcZlOvL8UyAaDlPmKwNnwbRfq
	 YaZAscFV62286DBQFUtpS6nHmeQhQ1wEpV2le9J/ycqbm7BQHZvwiD+UaO+9+aG2iwzal
	 yuPNqi1S7HpPsOJB5Ny4prkmguKo3DPSnHPRctkKBMi7B35nIwCiCp+nWxjYu4hQzvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618747;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OAHgFqAriW0m/PiLl58SteQ1Hz2/fi79dGPTUYwDDW8=;
	b=kqC0wWqz0+tq+NMEVPNqTEvmF3smBj7rlflF2Xma7Gz/EHBYoNG+Q8k4Beat1nve2sdY
	 KR94zWk0U6EK/r2oqAXI2DSrn4I9GQdAo9JXwSLfjDAKxDCKGpN8L6qF/g5SDVMSBCb7X
	 FbZb6mTaqIa5yYPTzsGTlUI/lxagAM4+k0KNrROLqxFsJx5ckgZo5g+wZ/wDnrAltnz8Q
	 SAAt8imzH3x3SYrsJjhjCBqpNNusjEfIOPrzFgMVBMca1OWoVB8DRT3ZjW7efQCyp4FFr
	 QYYOFJDf7UQbOoUYoEAqg3PCBTv6B2uRztPvo1He1LGprpBFS/BVG8NQQ6fKUhPaYIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+4f1ovO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F945606A338;
	Fri, 18 Dec 2026 18:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+4f1ovO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 762F61F000DB;
	Fri, 18 Dec 2026 18:32:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618746;
	bh=OAHgFqAriW0m/PiLl58SteQ1Hz2/fi79dGPTUYwDDW8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=n+4f1ovOKIQu1x0/h3sB/LWFIU7Gp8I1NbLZu2LLuH7UAzP4VDL6kyKdy+T1WMRoI
	 9TK3rFC8uYR9jPYNUQZJyJ1i76JuNsF+V59dvbP8ZObHRFdhTixpPdf3iBYlEaQYjN
	 tu84UIiusGeM5Gcp9H/PY22/n/dqnV5pqlu/JGsCySu6f/pGxHTAAoYznrv8ELsp1k
	 /RB4tCctosyoVUWjvVie53oZkoR74NHQvF/SgW3BA0NLoFNSnbXSrLfy9yibBaOCUQ
	 C/Np4wZeFW2dC7Y/+i6JWsfhogfBlYkYNRzb5GyrX8CzBhy4sFo7kFlIkr9OfRg/8O
	 0nnPruSVXXZnA==
Date: Fri, 18 Dec 2026 18:32:18 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Pan Chuang <panchuang@vivo.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: light: opt4060: init completion before IRQ
 request
Message-ID: <20261218183218.7eb355be@jic23-hlaptop>
In-Reply-To: <20261213-b190-v2-v2-1-975ed901fedb@stu.pku.edu.cn>
References: <20261213-b190-v2-v2-1-975ed901fedb@stu.pku.edu.cn>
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

On Sun, 13 Dec 2026 16:21:40 +0800
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn> wrote:

> The threaded handler can run before devm_request_threaded_irq() returns
> and complete() an uninitialized completion.  Initialize it before
> requesting the IRQ.
> 
> Fixes: 0c6db4506ad0 ("iio: light: Add support for TI OPT4060 color sensor")
> Cc: stable@vger.kernel.org

Have you checked if the driver setting initial register values is sufficient
to ensure that no interrupt should occur after the request?  I.e. is there
a path to this other than spurious noise on the interrupt wire or badly
behaved interrupt controller.

If not, I'm fine with this change as a reasonable improvement in ordering
/ hardening of the driver, but not as a fix that would need backporting
to stable etc.

Jonathan

> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Initialize the completion before requesting the threaded IRQ.
> ---
>  drivers/iio/light/opt4060.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/light/opt4060.c b/drivers/iio/light/opt4060.c
> index 8253a6a8bee4..09cc95c0349c 100644
> --- a/drivers/iio/light/opt4060.c
> +++ b/drivers/iio/light/opt4060.c
> @@ -1201,14 +1201,14 @@ static int opt4060_setup_trigger(struct opt4060_chip *chip, struct iio_dev *idev
>  	if (!name)
>  		return -ENOMEM;
>  
> +	init_completion(&chip->completion);
> +
>  	ret = devm_request_threaded_irq(chip->dev, chip->irq, NULL, opt4060_irq_thread,
>  					IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
>  					name, idev);
>  	if (ret)
>  		return ret;
>  
> -	init_completion(&chip->completion);
> -
>  	ret = devm_mutex_init(chip->dev, &chip->irq_setting_lock);
>  	if (ret)
>  		return ret;
> 
> ---
> base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
> change-id: 20261212-b190-v2-14d1125df270
> 
> Best regards,

