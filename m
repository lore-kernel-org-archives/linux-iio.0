Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797207601;
	b=bOZdMrxITKro745oNHXWDZw/a7ExRQCWxCXBISy4WTwxs69GlXh0OeNPjtj0spPq3P/k
	 oo1pDks1bI/1YYuJkOtnbQRAdH4zRkO9Ee5aIthWEMVrIaNWYRpy8fz30nCj0Bs3kbnsz
	 vjZ9mS1ZLtsUO/dTO7lhFfWSMxcLGQJqzFzJOvNhXqVc8bYlC+ZSFIKXJ21Sd743oCsQp
	 QMsVxRUwMwZVbGmRtotAg9nFgcsY+9RUJ3xbyKf9a/MyVz7U6wWD8pBEJvE8UQdv42P7Z
	 6Px2gw6ej3as5X0DnVqgagaipWVq1CMI8C9ZWCzps8/qqdufbqloKYSxK25opA3IEsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207601;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=R5u7wOyXUUheNXjjIlg/nNdhbq7nRLikw3W9SUoikgw=;
	b=ej0gctRYa5J4582XjdG7JxT/tuY/gAOsVZzugCtuGnWI0EKR+D58z9QbXy+DazKZDvDT
	 YJ5yAa05HU+5a1HDS8Q5XU9LGSLAEios9d8K2qTSCtHQX5ygdTGCuq+mVgl5Ky3s84Awi
	 R5WYxGxZgfPz3JP3KYKeg2G4FZJX0xD5x3IjZcaIjhWTG2J6lKgZlLQRrTVPj+AHx0mXi
	 yr2jatcqR5SdV2OC6S0JtWRSLsVrjc07fwtqPnzzQt8BgX6u+ObfiZOtjY0+63WfXo59n
	 Ou7CpLYVzdTmKn9ikd5UQZhWP/HWtseyG0r2uavae8s7X4EmSg9Dj8D5FFKQdaMKdIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDtOzz84;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC124606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 00:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDtOzz84
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797207601;
	b=miXWmLbDyIWhpD9gCt/7odDNq0gk8I+4in5T6Krfr1H+5HNvOOhKZlOLunu+g0dvNKbQ
	 9b+9us8CGNEu4+YBZnZ13US6lxHCcanC2vgBWhhxWhDKfOS2Y5pjztjCR0GBWL95+ZDVc
	 yE7R+giwDi9etSc+W4KglIjYZQRolcjT7vqzRFB/96agIYN/c7NLK5bkiNdFvsbcYDJUh
	 nQoMOgv2MFqxGvkCMBXfcsFam9AcEyq3mYh0V7vjJG3jugcG9DLmwx3SU56YBgI2S8SRu
	 O4WenIGZQnANMUwFxp0PqPxgeyNTdFGZlqODjdMo3rsYL7QpG9KRI7Im6FYU8+9EhjA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797207601;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=R5u7wOyXUUheNXjjIlg/nNdhbq7nRLikw3W9SUoikgw=;
	b=RgHTIIpQRl37lWXmPx3atyMTi6MsERxn6cgMveAkfYHRIdA21+deC8DjIsK4VLTv/FI/
	 UO/vUxcnLV6QxnYioI2LXuYPHrb6UD7JqnJ/9nrRhR3Xz/en5N5MqLm7GbfdTy2hWzNQA
	 vooMU/GYhfhxz++W0inNIficZZkbqfXrnO29yKpm2jlJ1Zfn08mZXwsZAk7nocjKpbVzF
	 J2+U023kwuuX3BJ/lU92aV2LFqPrGkiVI5q4qKp6YY2sCwS1IPWj0OgqY58F4FUyP7wvw
	 Rrzpze4LNQSVAeH6u5ilUEr1AR/9Kp92a0Vf91BgbIYTLoUCQdu4mWXP67cn1udQ7vQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CA5B51F00936;
	Mon, 14 Dec 2026 00:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207601;
	bh=R5u7wOyXUUheNXjjIlg/nNdhbq7nRLikw3W9SUoikgw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=TDtOzz84ewJ4x0yOrHEp2Q1Ax6dr/smQUmT2AE+D6Pg1aaR6tJyYnnSvcamMPnzOM
	 7o9+mmuhAMLS77h6kihSWv9++Z/4ayjE/hTsGTiGSWuI9e11/ajXhMtigfvCWT4PMl
	 btXuBo+Yvnsxj6YgTm+gElF6fMTIL5DtFZg8y1oyW77KxLsokUr25kEJMqdJfUB050
	 LO881hf/eS4VDKZREFOYftHPIfxPbdH1IgeIMDEp8WVSl2Z5WjqcSO0MVMWJ31QN5V
	 LIj6rTmH23Ju66kEluJbJXt9oMXyemtNHhpt0AsE62xkB8v9leLenwKkOyCjju6IQ8
	 Hj1bQgS7M6trw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 20D334F70E;
	Mon, 14 Dec 2026 00:20:00 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Subject: [PATCH v2 0/2] iio: temperature: mlx9063x: Reject zero emissivity
Date: Sun, 13 Dec 2026 18:19:59 -0600
Message-Id: <20261213-kbug-l2491-v2-0-2f19634095d2@illinois.edu>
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
X-B4-Tracking: v=1; b=H4sIAC82H2sC/22NwQ6CMBBEf4Xs2ZruSlQ8+R+GAy0rrBJqWiAa0
 n+3xauZ00tm3qwQ2AsHuBQreF4kiBsT0K4A2zdjx0raxECajkh4UE8zd2qgskJFrA2WzUlbrCA
 NXp7v8t5kt/rHYTYPtlM25EYvYXL+s70tmHt/xQuqlJLYsjkbw3iVYZDRSdhzO0MdY/wCcbsBK
 LkAAAA=
X-Change-ID: 20261213-kbug-l2491-2e0b14a70c19
To: Jonathan Cameron <jic23@kernel.org>
Cc: Crt Mori <cmo@melexis.com>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797207599; l=1361;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=eZV6DNt5ZHqFp4zhp5r9F4WJrSVamX/osDSlE5BCp2U=;
 b=DEl94b5EeKSh4mhfrGN/27+y7SrVXPJi7rH56MhmTyQNuRMIMiGfmf6QdlLfeAEQH5+QDjxTH
 Lgp/MAMR0/mDLwD4Bj7AmjEt1YF1uaq9gmxNQ8nL5cQhbdHOmU8vbuU
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu

mlx90632 and mlx90635 accept emissivity values below 0.001, which are
stored as 0, and the next object temperature read then divides by a
value proportional to the emissivity. Patch 1 fixes mlx90632, patch 2
the same check in mlx90635.

Changes in v2:
- Reword the code comment (Jonathan)
- Add the mlx90635 fix as patch 2 instead of a separate patch (Jonathan)
- v1 of patch 2: https://lore.kernel.org/all/20261213-kbug-l2491b-v1-1-648cc6fcc0c0@illinois.edu/
- v1: https://lore.kernel.org/all/20261213-kbug-l2491-v1-1-142eceb8bbe1@illinois.edu/

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/iio/temperature/mlx90632.o drivers/iio/temperature/mlx90635.o;
  no new warnings.
- checkpatch.pl --strict: no errors or warnings.

---
Weidong Wang (2):
      iio: temperature: mlx90632: Reject zero emissivity
      iio: temperature: mlx90635: Reject zero emissivity

 drivers/iio/temperature/mlx90632.c | 4 ++--
 drivers/iio/temperature/mlx90635.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)
---
base-commit: 440601bacbd62b066707d2ed517be311be9874d0
change-id: 20261213-kbug-l2491-2e0b14a70c19

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


