Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978820;
	b=XvnzP63KJdmm/hKTd5Sza3NdVO6+7OHXU+Q6L986BA6N5bwcmYLB8W19CTbDXgSOSQiB
	 yEGKyn8NlbMydDd2rr1/RnZDy/hY0xWj+Me6eP/1QeBgGFdv5mKE83611YMklbN/hecVh
	 TrUX/z2LZg3Mx7z5NCMIsuwHcaOXv3coriP8GUfA3GyJlBfrLuCYgYqrSpLKYrqelTzca
	 nIgrzGBanKaE4fzBr1ix115OXTHNCpTl9oL5WOESjDNMHsNFHv7oUeq01cnyWQCI2CgQ3
	 Bv7N1gObzKtMvxGpBqD7Xg9m/EShHXa1U2vUfeEwW17ufabWEAnpq/5zW6PJ3paZVPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978820;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EyJ/evtTFFHXii3MJrIaFLBHWl+JJYVrhcwtWrgO4nY=;
	b=gv/iVOrVRa7+wSuSAWzi9gX+bGnz0hWK5cMRPUgemDJmtAT47QcgKefydwRsBYAL8UVd
	 bS+1/WfFpTSmJ14U/+UlOcq8D9X2TKlLqsfq5qet5ckyG64Uhx0BHwlH1JT/kJdQuaPuI
	 S796IhiKiNYDz8uhtn2TyngUabN2fo4klGkwznJuNFeAXjM51A6/hT7kkipGphZhQHkbC
	 8QcyyZXZXdPpGCzSmHZq/CInQSlpcwFwwAb0Ve6dcdVls0xp5NRe+ba2ioCnBX8zYx3fW
	 iUWVlB90M/ZIkNfTgvcPCjwUMqirur9dgDZNm/2jBzj/1zIPS+lLK2RI7fIwyVgOBxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkCJd+nn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEDB606A325;
	Sun, 29 Nov 2026 19:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkCJd+nn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6436E1F00897;
	Sun, 29 Nov 2026 19:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978820;
	bh=EyJ/evtTFFHXii3MJrIaFLBHWl+JJYVrhcwtWrgO4nY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XkCJd+nn8if6rsN49+U/KbFuSTLXBmvoZyn0SATl8i+j5Zn9vxy0mS1Gd4FB+yrK0
	 TJll38Ft2YrWBRoC0KKDbET3ByRztk/yvlLUFhwLE+UXGzCJeH+OvUOYikdDRwoify
	 kVHdv+xEhNKbPqnOsOHH/zOANpdW4y+JL/bqe4y9bPZ1achqxu/z0i/T/HxnqzM5u7
	 gRzgcVHr7KSzuijGxWXYuyhLYFYkEIH2P2ZyPRkF39rLFmeArvHHfHe/K/rovwyg3X
	 uTZ1cljbK4aU5zv7qnMp6EE3lyk9h/qCVCCcJ/q8k3+ugK3YquxA/9JEaJlPodgAA7
	 d7GWiPpUxlVyA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Moksh Panicker <mokshpanicker.7@gmail.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	linux-iio@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y] iio: light: apds9306: fix PM reference leak in apds9306_read_data()
Date: Sun, 29 Nov 2026 13:59:40 -0500
Message-ID: <2026-11-28-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128-apds9306-612-v1-1-5df62a3d7a6c@certik.com>
References: <20261128-apds9306-612-v1-1-5df62a3d7a6c@certik.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> [ adapted to 6.12.y: no PM_RUNTIME_ACQUIRE helpers, goto the put ]

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
