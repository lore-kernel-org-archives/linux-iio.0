Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981131;
	b=2CjNNkfm6HOJjmZ3558m0WKinuu0gJMvSytlQsGdTMmCdUzgzWx1fxpHBw+BgbG9BhYt
	 tUC64Dn2AETbSCNK+qOlK6bMghNFKMSiVCnQu6m9qct3TYNfRdvl7yuevrhvku5374Jnu
	 X1NTa4MQnUw5ShFSuD/SWER6/eFo/rUv9hZypTF2vTZLCB16J33aQZ8RsK3XUwNkzJebl
	 wdJTBGkYM37V52U5PvhNuMKntXLVLhVXasGhmg2/H7b0tNFS6bZpJnE0ncEW1HC9ZQi2O
	 LKCz1m/bR8ooCDYGSeOxEDtXqzzFkXDwkjJ4M/46y/Kac6s/9iOmQDnhubauif3smTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981131;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sk8WlILQrlEBq5+zBb7DznUVWrh/GRAOfzIRHCZMqYk=;
	b=4wZN87WLs+7617gHodpVv/nD4TafeRf1Z0gq97B95w2NXCKiy+k51vp3fkMVk+jP7+Ez
	 z3+Y3vSjPPXu26P4oWEy2KAGnubs0XgOAAao4K7t9jLwTf25vWSiGnwr2xgXsw/yBJUoe
	 FARl+0JrrtsDnD1xY6Ujyeu25do1KQRHNiSsctDEEWiFrqK1kxlvrMbYbTWCEsQxgjyxx
	 JLxo69wdJs2YDrqxZ9T4RjhUKKI8ABHJdDs7JoSmodD4mj+5muM0XbPmtUmwKVlhKKx66
	 KInrYUuy62894pbaXf9J2oA1AsK2pfwh4g8Ie4mxggICllKOR8GUwICCkm2BpMIsXCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOvCbpkD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F83D606A32E
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 09:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOvCbpkD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDAF51F0092B;
	Fri, 11 Dec 2026 09:25:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981131;
	bh=Sk8WlILQrlEBq5+zBb7DznUVWrh/GRAOfzIRHCZMqYk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QOvCbpkD2C/1iM24Ppg4YqWqTzx46vAwMKXyikHiUkpIlRS9nWWEFBBcB3ZmZVsXx
	 NOQLWSXFjMNgxCPQx0KzMU7MlDHbr2JmPA4ZNz6BKlFxYVHPptXjOrmrWkXesabGWT
	 aImxBBFOMZQXgpxeIGJk8WMeWmn6Fio7He+6qlzfSvshON9MccBb4JSnILbyjYB38g
	 aD1JXLzOxSDhxlSd1JLC6OiOgzAxZ2KqvmXn0vIpHgJPPikyEh1f3FO/LbI01tGemD
	 BElwLf8BjsdonfCbVoj4cWpzmSECCuVL/OUItBKnWBSiZutlOTAJhZxlFCHxvF2H4k
	 GLIu1dVlovlOw==
Message-ID: <d2ae50dd-ee42-4610-85d4-cfe24fa477ee@kernel.org>
Date: Fri, 11 Dec 2026 10:25:28 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 2/6] iio: potentiometer: max5481: Group IIO headers
 separately
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org
References: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
 <20261210-b4-max5481-cleanups-v1-2-3a00f695be41@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261210-b4-max5481-cleanups-v1-2-3a00f695be41@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 10-Dec-26 22:28, Oscar Alejandro Sánchez Lucero wrote:
> Move the IIO subsystem headers to a separate group after the generic
> Linux headers to improve readability.
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

