Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514319;
	b=4HAcfv4qz97+rfg65dNQc2kNPb/v3S6kLw0d/nJS2CgTyD61/OgSUNHNcRowrPE2Ysug
	 ufxlx5azv5z+BK4WqA6yH2lXsFuHeL4lf9rcuBBziBd7rg9YLHuRF7v7sSKfbbvuSRMNn
	 VYRbcDF7tc6qEkui9aBIYY+6Ij/ZYYZWZk/10H56uI6Wb7GqsLdKw9/ZMuWF+tujvf9YN
	 NxTH1XM3c50NNvoglIRHx7qEuzHQDyZ5M+qNQlT24JjHiNOkS8Pc35jwx9urriP6Xa2zI
	 mjDM6FLh+4duT4o8+BxtR78Dta7mtMI8yu2C62QQwZ8XhBgvw+LvzNgveWjNJnNN6ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514319;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=bdpy3h6GQR0/Dq2TgtzyzuMjC7JPn5BixO6aF+a7Bm7/r9bU3qHAUdsbnFOAZsr0VLMB
	 TRDXZzBZYE+y5KKHdBuIk5c7pioUcoSHvKBcxedKmWBxlNuGkjKkbQcsCLq4ZNYBn5CZY
	 6kyTsEgiAK1zRqtrm1Es2x2gmeErxDon+v97HaV0YoWpOAv7grdDUH9fHlWvW6HqL0bWe
	 u9f2raTr5o5OTe7SsaV2zdnNHMfIJoVIyl5hMyXWC5TFXv5yNwqoR4KXCcBIfH33Zr5P6
	 utw0BxIn6Z+oZDqduaSrDnTjsOPS58ZLubmkK7OD4BLsz9tZ0wabD3yy5Sl5qeSDuvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZdYtAce;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9D9606A31D;
	Thu, 17 Dec 2026 13:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZdYtAce
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66D2E1F00936;
	Thu, 17 Dec 2026 13:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514318;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nZdYtAce5UrUXB9SmQ/iboWoT+k+xYm9MbudyqIOhKfmkaFxSi6S7Y8BhUQBIRMsE
	 FNGCPqJRg/BVp2y+5+SNnrTUW+3diLky+YjraREJdzKY5G31ET3IuA6WlY1/EhIXRT
	 BIbUzeHtlh3xarcV+6r2Nq49LiYM/2n43Q+YoOy51DoFcZ6uyeXFWvpm6flGydrg0r
	 SPy4hyZ5cwmoqMcIHY+cTGbzLRvkkHBxAHvrvZdX0NWEpwBIL3Y8YcW/krEKMVfHom
	 RuaJeCP4Yh70dLYjI/F9gjYlL7ih61SOZ4l6ROpAB4UN5UWxVuNgb5tSzArhkf/qBi
	 +BX+oJva16TaQ==
From: netdev-bot+sinfo@kernel.org
To: Claudiu Manoil <claudiu.manoil@nxp.com>
Cc: linux-pci@vger.kernel.org, netdev@vger.kernel.org, bhelgaas@google.com,
 vladimir.oltean@nxp.com, wei.fang@nxp.com, xiaoning.wang@nxp.com,
 imx@lists.linux.dev, s32@nxp.com
Subject: 
 Re: [PATCH net-next v2 0/2] Fix ENETC v4 VF reset for erratum ERR053454
Date: Thu, 17 Dec 2026 13:31:57 +0000
Message-ID: <179751431798.3303.13841250211591063902@kernel.org>
In-Reply-To: <20261217132558.2526772-1-claudiu.manoil@nxp.com>
References: <20261217132558.2526772-1-claudiu.manoil@nxp.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
