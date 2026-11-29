Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986465;
	b=Zs4ptaPMaOQF4TLVurbqEy3UJwFf+jXaxjzYQzIubb05nvm41UfLPFgGUzGAXzrh3a9v
	 0ulH3K47HEzJTkKlsfFTDkeqtQSggd1yOC55n0WSE34+9bRMVKPM2p/00umudajH1DFoX
	 QCAhQwU8hpFoDdqsYFTUXd+A5mgdGhwEioxwiR7q1ujxQ92GTrgkPA+AhZXCWd5qKx8ki
	 AiZa5BI3yfhNugyYoHILgeBdMNQdGOoxeU7zcAillPVGpNQ50GfgI1lfrjmdpGQDYVA2i
	 g8tHnqAhe2mUoGKMpT/BmA7WUdWsuT4ueZf5mf4lBKmwISgGnZXfpSk87LJXT8ZGVUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986465;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0bWDForKnOq6sYvL6uQswZNTGmaSmeu9iMNUNC4Qyog=;
	b=EAYc2K1B8l8w/805Z/AYkcSWkQKcm21/5uUMorisSBGXGGxaeohG92nGgbDHZM4KWi9X
	 7PST9Q3oRtsqXkktlRcwOlf6yxqFaud1Y0f0/TvXYM25NRVDsJK+5ntEe41uO1HGw8IKM
	 gmylTt8zFZpK21bUyt8cif1boI8F4Sifaqg719LT2ECL62Z8bsfQWpcCtveXafkvRfyCn
	 m7BGhPLDQB+8urY7FUcmxYhC3XCNsI6Yms7SluI2sjlNzVj1EYfbVWku23j7p6VLCKdw7
	 rGk05KR5YKHVOwlGjUU/N0anBsgrTv/t7THqmS4wnibBf0Zvkv1gfjquVq3v4u8EpcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D09tnnM/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AAE606A31C;
	Sun, 29 Nov 2026 21:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D09tnnM/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53FA71F00926;
	Sun, 29 Nov 2026 21:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986464;
	bh=0bWDForKnOq6sYvL6uQswZNTGmaSmeu9iMNUNC4Qyog=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=D09tnnM/wBzKxUvUkhXfcyaamsJFl4SoYITKCnTUbW8OTXNHFbAC6zZPlA118BUPQ
	 TFZENmTNmRJEB7zTEiepBOhJxT49I1laPe/yotGIKvFluKIKKlofa4za7D4KEVcm9o
	 uHYvTo1lzsRL77IZ1LCncOFzIVHRVLFvKaU0skk5s0fOYpBjYvsMZt7A38lCf0A2Dm
	 iUxTe64gn2dQkeDGlpfrnw/i/Izq23tPKCDpgJOvfQvMPzAAn+QcTvJngZUhwwZ0Go
	 O9DM+u4pxlnBVX7ljMS9o5iGfztK65dXTJOW2GJU8RWkgcW43q9FuUfXSS98kHgveP
	 AO3b77OZv43mQ==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:26 +0000
Subject: [PATCH 15/25] iio: proximity: isl29501: don't push uninitialized
 data on read failure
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
Message-Id: <20261129-messing-fixes3323-v1-15-f01aa73aa628@oss.qualcomm.com>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
In-Reply-To: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Tomislav Denis <tomislav.denis@avl.com>, 
 Matt Ranostay <mranostay@gmail.com>, 
 Abhash Jha <abhashkumarjha123@gmail.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>, 
 =?utf-8?q?M=C3=A5rten_Lindahl?= <martenli@axis.com>, 
 Dan Murphy <dmurphy@ti.com>, Sean Nyekjaer <sean@geanix.com>, 
 Tomas Melin <tomas.melin@vaisala.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Lars-Peter Clausen <lars@metafoo.de>, Leonard Crestez <cdleonard@gmail.com>, 
 Peter Meerwald-Stadler <pmeerw@pmeerw.net>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dixit Parmar <dixitparmar19@gmail.com>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Stepan Ionichev <sozdayvek@gmail.com>, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
 Joachim Eastwood <manabian@gmail.com>, 
 Tiberiu Breana <tiberiu.a.breana@intel.com>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Tomasz Duszynski <tduszyns@gmail.com>, 
 Alison Schofield <amsfield22@gmail.com>, Christian Eggers <ceggers@arri.de>, 
 Andreas Klinger <ak@it-klinger.de>, linux-iio@vger.kernel.org, 
 linux@analog.com
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1365;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=CCudasFs+wfQG1HJg1ABMP50s0I+dq5nDSH8PlPoqZU=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPbXVgYXfNb/Xblw73ewSDCwUX3isDqyp/l/
 NtUK9j4pKqJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2xEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiHu0D/9wP3+wJtCfLl8xvAvxCthPIVUHZKvfrgLYU4mUOIL3bij
 Fz6rfbqEIlVELgxw63k2b6aR4ad6NEfCRmZKjXzrTZtLtkJ8oAXSp8HDqPk+ikVmy3AL2tqmXmY
 4jOS7ifux5564x8668i25u21mvJ06mBGxqeEeMsBG1SsqL7AQovkn51I9aDkCbZ97rTJF3gduMo
 UU9ZM1fBQAnmuyDwl12N9YITv7NZZmbe/RINiIimw+AwkcE7NvoyvOGT61GjhS6IflTdS8jLrWD
 0oXpWLCIXuhNRAYnuJhafop5GCjbfS2qZrwAItxfRZJ3bvtOqPuzbCgVMV31WgBhb6iegN9sudX
 ny7yQz6YtZEqgTqk3sayBvzQ23c8hr4GHZUpb+qSlO3ElJGWOJZR/oWXzzAnwciiAkdmYY31Rd+
 AbkXTToMQiX6GV059XKx0hMCY85C6l9WadJw5jJS8BlqOlR/HnYChaZa1km+clivDOJ+/+s+HoJ
 bGr/Qm/Wx3YrjOKbxIQu8dy84Xxoe4mD/9oNssr/gbCZwphwsN4JEhrgRWO57pWKV4E3DQPQFTx
 2ik/+xnICN8gftPb+1Jq9kURE7olaDFN4T4tLlxVE2j7QMPAOm7AhswDCrABQ5h6+pF/A1G3yEd
 0Z2UzoD28N8kPrSsGqtoIZNmrzSCL8iCOjrNkpQ==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

The trigger handler ignores the return value of isl29501_register_read().
If the read fails, value is left uninitialized and part of it is then
pushed to the buffer, leaking kernel stack contents to userspace.

Check the return value and don't push a sample if the read fails.

Fixes: de18e978d0cd ("iio: proximity: isl29501: fix buffered read on big-endian systems")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/proximity/isl29501.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/proximity/isl29501.c b/drivers/iio/proximity/isl29501.c
index b337ee530972..69ee3456c60c 100644
--- a/drivers/iio/proximity/isl29501.c
+++ b/drivers/iio/proximity/isl29501.c
@@ -942,13 +942,18 @@ static irqreturn_t isl29501_trigger_handler(int irq, void *p)
 		u16 data;
 		aligned_s64 ts;
 	} scan = { };
+	int ret;
 
 	if (test_bit(ISL29501_DISTANCE_SCAN_INDEX, active_mask)) {
-		isl29501_register_read(isl29501, REG_DISTANCE, &value);
+		ret = isl29501_register_read(isl29501, REG_DISTANCE, &value);
+		if (ret)
+			goto out_notify;
+
 		scan.data = value;
 	}
 
 	iio_push_to_buffers_with_ts(indio_dev, &scan, sizeof(scan), pf->timestamp);
+out_notify:
 	iio_trigger_notify_done(indio_dev->trig);
 
 	return IRQ_HANDLED;

-- 
2.56.1

