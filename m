Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537066;
	b=bsRQQvaM7MwVFsBaCxd49MmPDb4MvrlT2ZHEcwt45IGn8NeTK9nb/4mUt9aIlNkt1V3K
	 lMHGfP1dEhWPtGB7IUiP4OXq6QqBl0ZvJaY+HbVPM5QX/DtWq10QjOhkD+dZ9iEYvtNhB
	 tv4HxwazZzIoNhFt2TsxBl8sQ89QqKrEf0ADKCUTL+ARF8FNYvLNDWIX3TV91ok78P3Ap
	 krwZVZClRxrH81DkO6pR+rc10R9r1FLqeSkW7CXr+s5zqL74sF/KkKEXcJm7ppe7MVN5L
	 NNHoKEL4t/5tT+Kox+weKOkfEeM+9YrOmUnRmN/OGJLJ64ZXBy4DRCY1c6o6s59zkvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537066;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=7qkFP7JlaN7bnNJ7WYfN7IMnZaKW9Es7hmGwuDRMKSI=;
	b=Uk2zpB4IEv+tQTI1tQB/bwMCVZScu6olfdbQJlAtdijK5IaQw1vWvHhk2Nz4ZM9vWub4
	 bUjUJGgTNQ9+Nd2hfJd2EfdGebzClh8v0UmnPM8rxhX0MrWgcCfMVPQ5p9q7GRhXRQnyD
	 38zGR1IBSUwZM4bYPUsgt+Avdv47mESnGD+K/HA1vI88ePxs6H0jkungW9/p9AV2WdTGD
	 pKWGpCNEUZHhF6r4tfGp3170nGPpgAuEggJBemMmmZc659RD0bo4Gk6MQ5wQ9zNstsIbh
	 cTuhB0cqtEu7RDS/5GffQWMfX3LG7OCw8Vq0bQ+0g9cZ5RKpUM7weR7YSAoIkHydbaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+P9VZct;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2072606A31D;
	Thu, 17 Dec 2026 19:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+P9VZct
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42C0D1F000D9;
	Thu, 17 Dec 2026 19:51:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537066;
	bh=7qkFP7JlaN7bnNJ7WYfN7IMnZaKW9Es7hmGwuDRMKSI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=K+P9VZctXMC6X/7w9cZ95ztzj0tiW4KoW0RRo19kFZD+nq2hW+MlBqiIfH+psmDQ6
	 OCRiCo/OGivGuN9oOCFBnhaogKoNBMICySeyyKFgYKZfNJyClsM6vEXQYq1/O2SvzM
	 t9HGx6eWa3iS6Df5WBGgDvEETgvL72DEzXDTzITrzKRZ8JAfmo3A8HUhiIsLrlobXF
	 woqPJ8SHLisLtVY4bXqVtWOS8dVWatfW+E3eegAMQjhPtw7ZX1D5FtGuSznrIOu2Nq
	 DgS9ZKOsJcXwPs/uAKu96F1vyrv7/sDWfCSJNlBqgLvA67E+D8+vrAg2oZ+1TSXQ0A
	 pXlm0y7y9R1gA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32C1E380823D;
	Thu, 17 Dec 2026 19:51:06 +0000 (UTC)
Subject: Re: [GIT PULL] PCI fixes for v7.4
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261217192458.GA2769090@bhelgaas>
References: <20261217192458.GA2769090@bhelgaas>
X-PR-Tracked-List-Id: <linux-pci.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261217192458.GA2769090@bhelgaas>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git tags/pci-v7.4-fixes-3
X-PR-Tracked-Commit-Id: a51a9aa8c9a7a1305daec97bbb62604de4f7cbdf
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 426c963dc35117b206c5e74993efa201c8e8db85
Message-Id: <179753706463.669018.8677905161831807924.pr-tracker-bot@kernel.org>
Date: Thu, 17 Dec 2026 19:51:04 +0000
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Jiri Slaby <jirislaby@kernel.org>, Marek Vasut <marek.vasut+renesas@mailbox.org>, Ja Mozart <zhangtao.ma@rock-chips.com>, Hans Zhang <18255117159@163.com>, Wenbin Yao <wenbin.yao@oss.qualcomm.com>, Qiang Yu <qiang.yu@oss.qualcomm.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 17 Dec 2026 13:24:58 -0600:

> git://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git tags/pci-v7.4-fixes-3

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/426c963dc35117b206c5e74993efa201c8e8db85

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
