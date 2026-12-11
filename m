Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962820;
	b=iFGKKHywKOkIlR4TCfTWnjMvifue/V11kAby10FttbE+ThLq8BTvrbzJPZFQV8L/Frww
	 YDuZ5R9nQwBiZjyvrKEysMS2O0mYPuxhYxwLesyjunLJeX/gg0rEX11sFOM7mMGjW8QLB
	 tyzhT4JvXyNf1w75zUh49nfN0Lgn/WSc2JTQDiKJNpf3/6334c7QabpX8DeDq475eRzrD
	 miKyuvIUOsm9SVE9E96uEF7W9SWUNvdYgXp1juKfMse1flp6mo9YRb1hieim4+9SiTv5u
	 HR7aViYzWaFXdp9QxxwZ7FFLvObI4lgWUHsV3Jxv0hSRN3djjL0SnydeJTTiXsr3BRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962820;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=gwxH3AfneTSwa+hNXkzrXnxqoPYRy3OZh8BxO5cnyJM=;
	b=dd5AUtgnxffmlLUHcT48Hhsf7raNq2etbMpVFUXsVQcR5k9+QC8HTPetGfUgdQy8FBSl
	 dNLkm1+VZlTmZkAR0kneo03dnvXz7GDe4vWZmUxOeqODo1MSQ8T3Em0rfXcpbMuM9jIE5
	 W9oNPx3/e6FBnmYmNwOfoI/PGbQbTBnQlICybTprmRz/cuW0lcQrm1t1GLTVBqgEpUdb+
	 c+k0Go5qk8XeCJZILh/wAViGZnQE/WlVgnR8vNyAsmdj6rIM+Zzb5xMQ4p8K3D/oYLSYF
	 L+l/kF0hBy3LaJpjpy8tsddeB0rTWaqAyhm9jHkm18RQNXveUSRCNNBbLxYNpyswe/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsvFJNWR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B86606A32F;
	Fri, 11 Dec 2026 04:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsvFJNWR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02D71F00A11;
	Fri, 11 Dec 2026 04:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962819;
	bh=gwxH3AfneTSwa+hNXkzrXnxqoPYRy3OZh8BxO5cnyJM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IsvFJNWR13j1CpoxDnNFH4yIrvzLNvByD6HUZ51oAJ5OlFqgV4neyUnkSy5qaRCtY
	 e6qW6z5zSgOlElbbeKUPq6azGSZzFp9pk8S8fuyF2PDEWNIas29fKCHJl0xCzen7nA
	 oP9MwJhanQWD+S+MT6aPnsh7tLNtWzjATr9Yhqi7TOgepZNrTHUsL5fGLjUoKDC8eJ
	 9NbvNp3ETzLBZlir8ncLLA7iv35KHuLXY8VyCbq2MAeD/43Wqr8DmFa2Bxw0QwgBiG
	 BpoVvlxgmmHxeJRAEi8zQCQSl1hOQfMsXgTYg7EN712pBjVs2DEv7XTx7yT1uMJLAD
	 klphE6dyfHGdg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A493803221;
	Fri, 11 Dec 2026 04:20:19 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: stmmac: intel: Do not call pcim_enable_device()
 on resume
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696281815.4064330.8910500770022750571.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 04:20:18 +0000
References: <20261201-s2p-d103-v1-1-4304d05f8af8@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-d103-v1-1-4304d05f8af8@mbzuai.ac.ae>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, bhelgaas@google.com,
 kwilczynski@kernel.org, phasta@kernel.org, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-pci@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 01 Dec 2026 23:14:13 +0400 you wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> intel_eth_pci_resume() calls pcim_enable_device() although the device
> is enabled in probe and intel_eth_pci_suspend() does not disable it.
> Since commit 77f79ac8de0f ("PCI: Remove struct pci_devres.enabled
> status bit") each call raises the enable count. Since commit
> f748a07a0b64 ("PCI: Remove legacy pcim_release()") each call also adds
> a pcim_disable_device() devres action. Both pile up with every
> suspend and resume until the device is unbound. The call does not
> touch the hardware, because the enable count is already above zero
> there.
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: intel: Do not call pcim_enable_device() on resume
    https://git.kernel.org/netdev/net-next/c/bbf93dd265fb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


